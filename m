From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Request: enable strictDeps and structuredAttrs for nix (the package)
Date: Tue, 24 Nov 2026 17:08:10 +0000
Message-ID: <592647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/592647
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to get `strictDeps` and `structuredAttrs` enabled on everything on the dependency path to `nix`: most of it has been merged and I have a small number of open PRs for the rest. However, the packaging of nix itself seems rather complicated to an outsider (with all the layering and sub-packages). I would appreciate it if someone from the nix packaging team could do that last bit - I expect that it would be rather trivial for someone who knows what they're doing in that part of the code.

I use https://github.com/SFrijters/nixpkgs/tree/warn-sasd-staging to see which packages need adjusting (via `nix-build -A nix`. Everything that doesn't start with `nix` has been taken care of as far as I can see.

@Artturin @Ericson2314 @lovesegfault @Mic92 @philiptaron @roberth @tomberek @xokdvium

---
GitHub: https://github.com/NixOS/nixpkgs/issues/592647
