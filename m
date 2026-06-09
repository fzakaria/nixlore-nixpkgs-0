From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffutils: move to by-name
Date: Tue, 09 Jun 2026 18:47:01 +0000
Message-ID: <530002.c4662965789@nixpkgs.nixlore.dev>
In-Reply-To: <530002@nixpkgs.nixlore.dev>
References: <530002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530002#issuecomment-4662965789
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NixOS/nixpkgs-vet

The error is quite incomprehensible, but my best guess is that the by-name one somehow clashes with the one from pkgs/stdenv/linux/default.nix (`overrides`).

Not really feeling up to diving in that whole thing.
