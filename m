From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastfetchMinimal: allow downstream overrides
Date: Tue, 19 May 2026 23:44:09 +0000
Message-ID: <521148.c4493124424@nixpkgs.nixlore.dev>
In-Reply-To: <521148@nixpkgs.nixlore.dev>
References: <521148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521148#issuecomment-4493124424
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Renaming `fastfetchMinimal` to `fastfetch.minimal` probably isn't that breaking, I overlooked.

But I don't really see why we'd need to do that, if it's just to avoid the `callPackage` restriction. Wouldn't something like this work?

https://github.com/NixOS/nixpkgs/blob/c53d77f321e805908364bef5ddf5fd2784f4f6bd/pkgs/by-name/gr/grub2_efi/package.nix#L1-L11
