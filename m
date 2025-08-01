From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inngest: init at 1.11.2
Date: Fri, 01 Aug 2025 13:21:55 +0000
Message-ID: <430097.rc2247981382@nixpkgs.nixlore.dev>
In-Reply-To: <430097.patch.3d90c7599709@nixpkgs.nixlore.dev>
References: <430097@nixpkgs.nixlore.dev> <430097.patch.3d90c7599709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430097#discussion_r2247981382
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inngest/package.nix b/pkgs/by-name/in/inngest/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +  postInstall = ''
> +    mv $out/bin/cmd $out/bin/inngest
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "The developer platform for easily building reliable workflows";

```suggestion
    description = "Developer platform for easily building reliable workflows";
```
