From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onedump: init at 1.10.0
Date: Sun, 01 Mar 2026 03:46:36 +0000
Message-ID: <450085.rc2868345336@nixpkgs.nixlore.dev>
In-Reply-To: <450085.patch.d118e7aa63eb@nixpkgs.nixlore.dev>
References: <450085@nixpkgs.nixlore.dev> <450085.patch.d118e7aa63eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450085#discussion_r2868345336
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onedump/package.nix b/pkgs/by-name/on/onedump/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +      - MySQL slow log parser
> +      - Resumable and concurrent SFTP file transfers
> +      - Configurable via YAML with support for loading configs from S3
> +      - Cron job scheduling support
> +      - Slack notifications
> +    '';
> +    homepage = "https://github.com/liweiyi88/onedump";
> +    changelog = "https://github.com/liweiyi88/onedump/releases/tag/v${version}";

```suggestion
    changelog = "https://github.com/liweiyi88/onedump/releases/tag/v${finalAttrs.version}";
```
