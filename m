From: "kpbaks" <kpbaks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] styx-cli: init at 1.0.1
Date: Sun, 01 Feb 2026 14:26:51 +0000
Message-ID: <485133.rc2751301472@nixpkgs.nixlore.dev>
In-Reply-To: <485133.patch.945cb78e3ac6@nixpkgs.nixlore.dev>
References: <485133@nixpkgs.nixlore.dev> <485133.patch.945cb78e3ac6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485133#discussion_r2751301472
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/styx-cli/package.nix b/pkgs/by-name/st/styx-cli/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +      "styx-cli-v(.*)"
> +    ];
> +  };
> +
> +  meta = {
> +    changelog = "https://github.com/bearcove/styx/releases/tag/styx-cli-v${finalAttrs.version}";
> +    description = "Document language for mortals";
> +    homepage = "https://styx.bearcove.eu/";

```suggestion
    homepage = "https://styx.bearcove.eu/";
    downloadPage = "https://github.com/bearcove/styx";
```
