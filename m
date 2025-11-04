From: "Joelgranados" <Joelgranados@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libvfn: init at 5.1.0
Date: Tue, 04 Nov 2025 20:04:18 +0000
Message-ID: <433639.rc2491904056@nixpkgs.nixlore.dev>
In-Reply-To: <433639.rc2421656245@nixpkgs.nixlore.dev>
References: <433639@nixpkgs.nixlore.dev> <433639.rc2421656245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433639#discussion_r2491904056
X-GitHub-Login: Joelgranados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libvfn/package.nix b/pkgs/by-name/li/libvfn/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +  '';
> +
> +  mesonFlags = [
> +    (lib.mesonEnable "docs" false)
> +    (lib.mesonEnable "libnvme" false)
> +    (lib.mesonBool "profiling" false)
> +  ];
> +

I have made both changes regarding nix-update-scripts. I have done `nix-build -A libvfn --check` locally and everything seems to be ok.
