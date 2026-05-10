From: "rorosen" <rorosen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k3s_1_36: init at 1.36.0+k3s1
Date: Sun, 10 May 2026 15:59:27 +0000
Message-ID: <517968.rc3215114694@nixpkgs.nixlore.dev>
In-Reply-To: <517968.rc3211090723@nixpkgs.nixlore.dev>
References: <517968@nixpkgs.nixlore.dev> <517968.rc3211090723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517968#discussion_r3215114694
X-GitHub-Login: rorosen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/k3s/default.nix b/pkgs/applications/networking/cluster/k3s/default.nix
> @@ -21,4 +21,8 @@ in
>    k3s_1_35 = (common (import ./1_35/versions.nix) extraArgs).overrideAttrs {
>      patches = [ ./go_runc_require.patch ];
>    };
> +
> +  k3s_1_36 = (common (import ./1_36/versions.nix) extraArgs).overrideAttrs {
> +    patches = [ ./go_runc_require.patch ];

Thanks. Alternatively we could be set it in `builder.nix` for all packages, but just for 1.36 is fine for now.
