From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] shinestacker: init at 1.16.2
Date: Tue, 10 Mar 2026 02:53:28 +0000
Message-ID: <498415.rc2909013824@nixpkgs.nixlore.dev>
In-Reply-To: <498415.patch.524ff2f7c6e0@nixpkgs.nixlore.dev>
References: <498415@nixpkgs.nixlore.dev> <498415.patch.524ff2f7c6e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498415#discussion_r2909013824
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/psdtags/default.nix b/pkgs/development/python-modules/psdtags/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    "psdtags"
> +  ];
> +
> +  meta = {
> +    description = "Read and write layered TIFF ImageSourceData and ImageResources tags";
> +    homepage = "https://pypi.org/project/psdtags/";
> +    license = lib.licenses.bsd3;
> +    maintainers = with lib.maintainers; [ ];

Could you add yourself to the list of maintainers?
