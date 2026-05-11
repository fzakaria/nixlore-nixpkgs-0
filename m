From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-mcp-gateway: init at v0.36.0
Date: Mon, 11 May 2026 04:47:52 +0000
Message-ID: <482712.rc3216410677@nixpkgs.nixlore.dev>
In-Reply-To: <482712.r4260773317@nixpkgs.nixlore.dev>
References: <482712@nixpkgs.nixlore.dev> <482712.r4260773317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482712#discussion_r3216410677
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/docker-mcp-gateway/package.nix b/pkgs/by-name/do/docker-mcp-gateway/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +    owner = "docker";
> +    repo = "mcp-gateway";
> +    rev = "6c7ffeea484ed3e301cd20eb6b5b38c162895f33";
> +    hash = "sha256-rcEoWT4egN/Mv4Fqm9NVzJG16+Cufp6B3u+7JPn673g=";
> +  };
> +
> +  vendorHash = null;
> +

Why? Could you please calculate and set it while updating the version?
