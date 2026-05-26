From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet_{8,9,10,11}.vmr: move env variable into env for structuredAttrs
Date: Tue, 26 May 2026 11:26:17 +0000
Message-ID: <524067.rc3303374794@nixpkgs.nixlore.dev>
In-Reply-To: <524067.patch.509c59e6fc23@nixpkgs.nixlore.dev>
References: <524067@nixpkgs.nixlore.dev> <524067.patch.509c59e6fc23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524067#discussion_r3303374794
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/source/vmr.nix b/pkgs/development/compilers/dotnet/source/vmr.nix
> @@ -397,13 +397,16 @@ stdenv.mkDerivation {
>  
>    # https://github.com/NixOS/nixpkgs/issues/38991

Could we keep this comment with `LOCALE_ARCHIVE`?
