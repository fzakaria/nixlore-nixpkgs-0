From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] torlink: init at 1.4.1
Date: Fri, 10 Jul 2026 20:59:51 +0000
Message-ID: <537974.rc3561967675@nixpkgs.nixlore.dev>
In-Reply-To: <537974@nixpkgs.nixlore.dev>
References: <537974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537974#discussion_r3561967675
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/torlink/package.nix b/pkgs/by-name/to/torlink/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +          ]
> +        }
> +  '';
> +
> +  meta = {
> +    description = "Torlink is a torrent finder that lives in your terminal, with zero setup and nothing to configure.";
> +    homepage = "https://github.com/baairon/torlink";
> +    changelog = "https://github.com/baairon/torlink/releases/tag/v${finalAttrs.src.tag}";

```suggestion
    changelog = "https://github.com/baairon/torlink/releases/tag/${finalAttrs.src.tag}";
```
