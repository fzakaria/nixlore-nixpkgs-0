From: "DuskyElf" <DuskyElf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fluxer-bin: init at 0.0.8
Date: Sun, 15 Feb 2026 19:02:42 +0000
Message-ID: <490554.rc2809832659@nixpkgs.nixlore.dev>
In-Reply-To: <490554.patch.5453fd164695@nixpkgs.nixlore.dev>
References: <490554@nixpkgs.nixlore.dev> <490554.patch.5453fd164695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490554#discussion_r2809832659
X-GitHub-Login: DuskyElf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fluxer-bin/package.nix b/pkgs/by-name/fl/fluxer-bin/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +appimageTools.wrapType2 {
> +  inherit pname version src;
> +
> +  meta = with lib; {
> +    description = "Fluxer desktop client";
> +    homepage = "https://fluxer.app";
> +    license = licenses.agpl3Only;
> +    platforms = platforms.linux;

```diff
-    platforms = platforms.linux;
+    platforms = lib.platforms.linux;
```
