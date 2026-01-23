From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] reevr: init at 1.4.0
Date: Fri, 23 Jan 2026 12:00:50 +0000
Message-ID: <482839.rc2720925328@nixpkgs.nixlore.dev>
In-Reply-To: <482839.patch.8982105199fe@nixpkgs.nixlore.dev>
References: <482839@nixpkgs.nixlore.dev> <482839.patch.8982105199fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482839#discussion_r2720925328
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/reevr/package.nix b/pkgs/by-name/re/reevr/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +
> +  meta = {
> +    description = "Convolution reverb with pre and post modulation";
> +    homepage = "https://github.com/tiagolr/reevr";
> +    changelog = "https://github.com/tiagolr/reevr/releases/tag/v${finalAttrs.version}";
> +    license = lib.licenses.gpl3Plus;
> +    maintainers = with lib.maintainers; [ magnetophon ];
> +    mainProgram = "REEV-R";

```suggestion
```
Since the plugin doesn't install anything in `$out/bin`, there is no need to set this value. I think the same will apply for your other PRs as well.
