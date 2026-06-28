From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openroad: remove unused pcre dependency
Date: Sun, 28 Jun 2026 17:47:19 +0000
Message-ID: <536353.c4826899662@nixpkgs.nixlore.dev>
In-Reply-To: <536353@nixpkgs.nixlore.dev>
References: <536353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536353#issuecomment-4826899662
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, I haven't considered that it might not be directly needed, but it is indeed just a transitive dependency they have in their install script. It works fine without it.
