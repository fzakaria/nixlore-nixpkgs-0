From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] skywalking-eyes: init at 0.8.0
Date: Thu, 19 Feb 2026 19:11:46 +0000
Message-ID: <486953.rc2829687518@nixpkgs.nixlore.dev>
In-Reply-To: <486953.patch.ae6e4f2feb8e@nixpkgs.nixlore.dev>
References: <486953@nixpkgs.nixlore.dev> <486953.patch.ae6e4f2feb8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486953#discussion_r2829687518
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/skywalking-eyes/package.nix b/pkgs/by-name/sk/skywalking-eyes/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  '';
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Full-featured license tool to check and fix license headers and resolve dependencies' licenses";
> +    homepage = "https://github.com/apache/skywalking-eyes";
> +    changelog = "https://github.com/apache/skywalking-eyes/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/apache/skywalking-eyes/releases/tag/${finalAttrs.src.tag}";
```
