From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_{20,21}.libclc: reenable
Date: Fri, 29 Aug 2025 19:29:13 +0000
Message-ID: <436446.c3238018435@nixpkgs.nixlore.dev>
In-Reply-To: <436446@nixpkgs.nixlore.dev>
References: <436446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436446#issuecomment-3238018435
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you mean
```nix
lib.versionAtLeast metadata.release_version "16" && lib.versionOlder metadata.release_version "20"
```
Right now I updated it to go up to version 21 only, as there's no version of `spirv-llvm-translator` for LLVM 22/llvmPackages_git yet. Maybe there's unstable versions of `spirv-llvm-translator` that work with it, but https://github.com/NixOS/nixpkgs/pull/432015 only introduced stable versions.
