From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] portable generation of configuration files
Date: Tue, 27 Oct 2026 15:51:28 +0000
Message-ID: <577887.rc4390905465@nixpkgs.nixlore.dev>
In-Reply-To: <577887.patch.126525368651@nixpkgs.nixlore.dev>
References: <577887@nixpkgs.nixlore.dev> <577887.patch.126525368651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577887#discussion_r4390905465
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lact/package.nix b/pkgs/by-name/la/lact/package.nix
> @@ -132,6 +133,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
>      }
>    '';
>  
> +  passthru.configFiles = configFiles (import ./config-files.nix);

maybe also expose that underlying module, to facilitate remixing/reuse
