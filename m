From: "AdrielVelazquez" <AdrielVelazquez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antigravity-cli: init at 1.0.0
Date: Wed, 20 May 2026 02:49:06 +0000
Message-ID: <522045.rc3270944257@nixpkgs.nixlore.dev>
In-Reply-To: <522045.patch.83a021e96010@nixpkgs.nixlore.dev>
References: <522045@nixpkgs.nixlore.dev> <522045.patch.83a021e96010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522045#discussion_r3270944257
X-GitHub-Login: AdrielVelazquez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/antigravity-cli/package.nix b/pkgs/by-name/an/antigravity-cli/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  '';
> +
> +  passthru.updateScript = ./update.sh;
> +
> +  meta = with lib; {
> +    description = "Antigravity CLI - A powerful tool for agentic workflows";
> +    homepage = "https://antigravity.google";
> +    license = licenses.unfree;

```suggestion
    license = licenses.unfree;
    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
```

https://nixos.org/manual/nixpkgs/stable/#lib.sourceTypes.binaryNativeCode
