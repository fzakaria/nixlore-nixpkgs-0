From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] mdbook: 0.4.52 -> 0.5.1
Date: Tue, 16 Dec 2025 19:28:28 +0000
Message-ID: <467009.c3662054106@nixpkgs.nixlore.dev>
In-Reply-To: <467009@nixpkgs.nixlore.dev>
References: <467009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467009#issuecomment-3662054106
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `staging-nixos`

Done.

> Do we need to update the fallback Nix paths?

The process for that is to take them from releases.nixos.org, where they haven't changed, so it would be a no-op.
I think it was acceptable for those to be a bit out of sync, but maybe we should
- https://github.com/NixOS/nixpkgs/issues/471439?
