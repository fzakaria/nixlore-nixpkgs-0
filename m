From: "bmillwood" <bmillwood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: switch to binary distribution from GCS
Date: Sun, 05 Apr 2026 11:45:07 +0000
Message-ID: <506671.c4188761175@nixpkgs.nixlore.dev>
In-Reply-To: <506671@nixpkgs.nixlore.dev>
References: <506671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506671#issuecomment-4188761175
X-GitHub-Login: bmillwood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ah, although I also see `pkgs/by-name/cl/claude-code-bin` exists and does roughly the same thing as this?

I'm just a bystander but I would guess we should make `claude-code` an alias of `claude-code-bin`, and see if there's anything from the approach you took here that you'd advocate for applying to `claude-code-bin`.
