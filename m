From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] check-meta: de-dupe maintainers list
Date: Thu, 30 Oct 2025 19:26:02 +0000
Message-ID: <456956.c3469719800@nixpkgs.nixlore.dev>
In-Reply-To: <456956@nixpkgs.nixlore.dev>
References: <456956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456956#issuecomment-3469719800
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC `unique` is very slow. Not sure this will be okay for check-meta's perf constraints.
