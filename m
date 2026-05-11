From: "ToasterUwU" <ToasterUwU@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tirith: 0.2.12 -> 0.3.1
Date: Mon, 11 May 2026 08:38:01 +0000
Message-ID: <518701.rc3217407215@nixpkgs.nixlore.dev>
In-Reply-To: <518701.patch.f62620fa3d60@nixpkgs.nixlore.dev>
References: <518701@nixpkgs.nixlore.dev> <518701.patch.f62620fa3d60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518701#discussion_r3217407215
X-GitHub-Login: ToasterUwU
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tirith/package.nix b/pkgs/by-name/ti/tirith/package.nix
> @@ -34,6 +39,7 @@ rustPlatform.buildRustPackage (final: {
>    ];
>    nativeInstallCheckInputs = [ versionCheckHook ];
>    doInstallCheck = true;
> +  __darwinAllowLocalNetworking = true;

Why did this need to be added?
