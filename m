From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sshm: init at 1.8.0
Date: Wed, 08 Oct 2025 17:16:51 +0000
Message-ID: <449990.rc2414531475@nixpkgs.nixlore.dev>
In-Reply-To: <449990.patch.799404675215@nixpkgs.nixlore.dev>
References: <449990@nixpkgs.nixlore.dev> <449990.patch.799404675215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449990#discussion_r2414531475
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ss/sshm/package.nix b/pkgs/by-name/ss/sshm/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Terminal UI to manage and connect to SSH hosts";
> +    mainProgram = "sshm";
> +    homepage = "https://github.com/Gu1llaum-3/sshm";
> +    changelog = "https://github.com/Gu1llaum-3/sshm/releases/tag/${version}";
> +    license = lib.licenses.mit;
> +    platforms = lib.platforms.linux ++ lib.platforms.darwin;

Can be simplified to:

```suggestion
    platforms = lib.platforms.unix;
```
