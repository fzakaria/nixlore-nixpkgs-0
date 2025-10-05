From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-backend: init at 0.1.3
Date: Sun, 05 Oct 2025 11:00:23 +0000
Message-ID: <447753.rc2404419112@nixpkgs.nixlore.dev>
In-Reply-To: <447753.rc2404299015@nixpkgs.nixlore.dev>
References: <447753@nixpkgs.nixlore.dev> <447753.rc2404299015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447753#discussion_r2404419112
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/terraform-backend/package.nix b/pkgs/by-name/te/terraform-backend/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    "-s"
> +    "-w"
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/bin
> +    cp "$GOPATH/bin/cmd" $out/bin/terraform-backend

the binary would end up named `cmd` :smiling_face_with_tear:
