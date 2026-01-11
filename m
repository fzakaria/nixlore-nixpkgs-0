From: "lafrenierejm" <lafrenierejm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] argonaut: init at 2.14.1
Date: Sun, 11 Jan 2026 14:17:13 +0000
Message-ID: <474068.rc2679597549@nixpkgs.nixlore.dev>
In-Reply-To: <474068.patch.bfdb4e398ce6@nixpkgs.nixlore.dev>
References: <474068@nixpkgs.nixlore.dev> <474068.patch.bfdb4e398ce6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474068#discussion_r2679597549
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/argonaut/package.nix b/pkgs/by-name/ar/argonaut/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  postInstall = ''
> +    mv $out/bin/app $out/bin/argonaut
> +  '';
> +
> +  meta = with pkgs.lib; {
> +    description = "Keyboard-first terminal UI for Argo CD";
> +    homepage = "https://github.com/darksworm/argonaut";
> +    changelog = " https://github.com/darksworm/argonaut/releases/tag/v ${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/darksworm/argonaut/releases/tag/v${finalAttrs.version}";
```
