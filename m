From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsh-artisan: init at 0-unstable-2025-12-08
Date: Mon, 13 Jul 2026 06:25:11 +0000
Message-ID: <526144.rc3568446712@nixpkgs.nixlore.dev>
In-Reply-To: <526144.patch.ff7e147c1877@nixpkgs.nixlore.dev>
References: <526144@nixpkgs.nixlore.dev> <526144.patch.ff7e147c1877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526144#discussion_r3568446712
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zs/zsh-artisan/package.nix b/pkgs/by-name/zs/zsh-artisan/package.nix

```suggestion
stdenvNoCC.mkDerivation {
  pname = "zsh-artisan";
  version = "0-unstable-2025-12-08";
  __structuredAttrs = true;
  strictDeps = true;

  src = fetchFromGitHub {
    owner = "jessarcher";
    repo = "zsh-artisan";
    rev = "4063d53fd310f715c7a8fb7d4e133812ef0b3128";
    hash = "sha256-O0Tn9zQWR0i7UWJ9VtOvxjqpqz9Sj7aKogdHZSOATC0=";
  };
```
