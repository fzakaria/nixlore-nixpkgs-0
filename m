From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linkstack: init at 4.8.4
Date: Thu, 31 Jul 2025 02:47:59 +0000
Message-ID: <428890.rc2244230256@nixpkgs.nixlore.dev>
In-Reply-To: <428890.patch.4aa02d33270c@nixpkgs.nixlore.dev>
References: <428890@nixpkgs.nixlore.dev> <428890.patch.4aa02d33270c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428890#discussion_r2244230256
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linkstack/package.nix b/pkgs/by-name/li/linkstack/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  composerStrictValidation = false;
> +
> +  meta = {
> +    license = lib.licenses.agpl3Plus;
> +    maintainers = with lib.maintainers; [ j0hax ];
> +    description = "A customizable link sharing platform";
> +    homepage = "https://linkstack.org/";
> +  };

```suggestion
  meta = {
    license = lib.licenses.agpl3Plus;
    maintainers = with lib.maintainers; [ j0hax ];
    description = "Customizable link sharing platform";
    homepage = "https://linkstack.org/";
    changelog = "https://github.com/LinkStackOrg/LinkStack/releases/tag/v${finalAttrs.version}";
    downloadPage = "https://github.com/LinkStackOrg/LinkStack";
  };
```
