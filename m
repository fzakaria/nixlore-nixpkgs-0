From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] utils: init genSecretsReplacement
Date: Sat, 04 Jul 2026 22:45:04 +0000
Message-ID: <503858.c4884038776@nixpkgs.nixlore.dev>
In-Reply-To: <503858@nixpkgs.nixlore.dev>
References: <503858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503858#issuecomment-4884038776
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ambroisie I made a small change In the implementation with far reaching implications. The generator is now a function that produces a file in the nix store. This makes the `genSecretsReplacement` function compatible with the `pkgs.formats.*` functions and the Freeform modules. This is reflected in the manual.
