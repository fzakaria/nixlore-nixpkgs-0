From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gophie: init at 2.3.3
Date: Sat, 28 Nov 2026 20:11:57 +0000
Message-ID: <472348.rc4728635392@nixpkgs.nixlore.dev>
In-Reply-To: <472348.patch.6260c76dd6c0@nixpkgs.nixlore.dev>
References: <472348@nixpkgs.nixlore.dev> <472348.patch.6260c76dd6c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472348#discussion_r4728635392
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gophie/package.nix b/pkgs/by-name/go/gophie/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +  doCheck = true;
> +
> +  passthru.updateScript = nix-update-script { };
> +
> +  meta = {
> +    description = "Gophie is a modern, graphical and cross-platform client for the Gopher protocol";
> +    homepage = "https://github.com/jankammerath/gophie";
> +    changelog = "https://github.com/jankammerath/gophie/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/jankammerath/gophie/releases/tag/v${finalAttrs.src.tag}";
```
