From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lixPackageSets.lix_2_94.lix: 2.94.0 -> 2.94.1, lixPackageSets.lix_2_95: init at 2.95.1
Date: Wed, 18 Mar 2026 12:54:53 +0000
Message-ID: <500176.c4082300085@nixpkgs.nixlore.dev>
In-Reply-To: <500176@nixpkgs.nixlore.dev>
References: <500176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500176#issuecomment-4082300085
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I couldn't find a changelog, release notes, or blog post for this, so presented without any of the above.
> 
> I looked at adding the 2.95 release as well, but am a bit unsure about some of the required changes.
> 
> ## Things done
> * Built on platform:
>   
>   * [x]  x86_64-linux
>   * [ ]  aarch64-linux
>   * [ ]  x86_64-darwin
>   * [ ]  aarch64-darwin
> * Tested, as applicable:
>   
>   * [ ]  [NixOS tests](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) in [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests?rgh-link-date=2026-03-15T18%3A47%3A30Z).
>   * [ ]  [Package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md?rgh-link-date=2026-03-15T18%3A47%3A30Z#package-tests) at `passthru.tests`.
>   * [ ]  Tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests?rgh-link-date=2026-03-15T18%3A47%3A30Z) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test?rgh-link-date=2026-03-15T18%3A47%3A30Z) for functions and "core" functionality.
> * [ ]  Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review?rgh-link-date=2026-03-15T18%3A47%3A30Z#usage).
> * [ ]  Tested basic functionality of all binary files, usually in `./result/bin/`.
> * Nixpkgs Release Notes
>   
>   * [ ]  Package update: when the change is major or breaking.
> * NixOS Release Notes
>   
>   * [ ]  Module addition: when adding a new NixOS module.
>   * [ ]  Module update: when the change is significant.
> * [x]  Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md?rgh-link-date=2026-03-15T18%3A47%3A30Z), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md?rgh-link-date=2026-03-15T18%3A47%3A30Z), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md?rgh-link-date=2026-03-15T18%3A47%3A30Z) and other READMEs.

Changelog/RL are planned but we are facing some unexpected challenges, hence we are delaying this. I suggest we make this non-draft once blog post is up. Thank you so much for taking care of this.
