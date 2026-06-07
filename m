From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.prometheus-client: 0.24.1 -> 0.25.0; add nix-update-script, modernize
Date: Sun, 07 Jun 2026 09:57:05 +0000
Message-ID: <525109.rc3369117868@nixpkgs.nixlore.dev>
In-Reply-To: <525109.rc3367926625@nixpkgs.nixlore.dev>
References: <525109@nixpkgs.nixlore.dev> <525109.rc3367926625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525109#discussion_r3369117868
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prometheus-client/default.nix b/pkgs/development/python-modules/prometheus-client/default.nix
> @@ -45,11 +46,13 @@ buildPythonPackage rec {
>      "test_instance_ip_grouping_key"
>    ];
>  
> +  passthru.updateScript = nix-update-script { };

Thanks for clearing this up, @Stebalien. I'll leave the commit adding the update-script in then, as it will make manual updates easier in the future.
