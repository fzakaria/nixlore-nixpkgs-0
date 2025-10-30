From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta: de-dupe maintainers list
Date: Thu, 30 Oct 2025 23:16:48 +0000
Message-ID: <456956.c3470675996@nixpkgs.nixlore.dev>
In-Reply-To: <456956@nixpkgs.nixlore.dev>
References: <456956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456956#issuecomment-3470675996
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for this, we opted to not do it at the time (minimal solution, and all). Recommend deduping using something like groupBy instead of unique too.
