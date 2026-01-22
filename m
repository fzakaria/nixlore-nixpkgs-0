From: "aaronk6" <aaronk6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nixos-containers: bindMounts fails with paths containing spaces
Date: Thu, 22 Jan 2026 23:04:43 +0000
Message-ID: <482452.c3787200747@nixpkgs.nixlore.dev>
In-Reply-To: <482452@nixpkgs.nixlore.dev>
References: <482452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482452#issuecomment-3787200747
X-GitHub-Login: aaronk6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to fix this, but it was actually a bit more involved: https://github.com/aaronk6/nixpkgs/commit/216a91946b26e6cf16f8323dca4fcea4a692fbce

I hope this fix doesn’t overcomplicate things. Maybe someone can review and let me know if it’s worth making a PR?
