From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.coqutil: 0.0.6 -> 0.0.7
Date: Tue, 07 Oct 2025 20:50:03 +0000
Message-ID: <449500.rc2411894488@nixpkgs.nixlore.dev>
In-Reply-To: <449500.rc2411383082@nixpkgs.nixlore.dev>
References: <449500@nixpkgs.nixlore.dev> <449500.rc2411383082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449500#discussion_r2411894488
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/coqutil/default.nix b/pkgs/development/coq-modules/coqutil/default.nix
> @@ -25,14 +30,23 @@ mkCoqDerivation {
> [...]
> +  release."0.0.7".sha256 = "sha256-A5QDQscZ9BUxxcGTI2RDYOKTZoCYexJQuGNl9i+Wt/g=";
>    release."0.0.6".sha256 = "sha256-c/ddrj0ahuaj9Zu7YBqK7Q0ur+LK7Fgaa//nxQpQcm4=";
>    release."0.0.5".sha256 = "sha256-vkZIAAr82GNuCGlCVRgSCj/nqIdD8FITBiX1a8fybqw=";
>  
>    nativeBuildInputs = [ findutils ];
>  
> +  propagatedBuildInputs = [ ];
> +

I’m not sure I understand the question. Anyhow yes, please do launch tests using coq-nix-toolbox.
