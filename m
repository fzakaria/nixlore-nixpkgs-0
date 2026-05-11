From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zsh-simple-abbreviations: init at v1.1.0
Date: Mon, 11 May 2026 17:01:21 +0000
Message-ID: <515631.rc3220707201@nixpkgs.nixlore.dev>
In-Reply-To: <515631.patch.763fbac26b36@nixpkgs.nixlore.dev>
References: <515631@nixpkgs.nixlore.dev> <515631.patch.763fbac26b36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515631#discussion_r3220707201
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zs/zsh-simple-abbreviations/package.nix b/pkgs/by-name/zs/zsh-simple-abbreviations/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +  '';
> +
> +  passthru.updateScript = gitUpdater {
> +    rev-prefix = "v";
> +  };
> +
> +  meta = {
> +    description = "A simple manager for abbreviations in Z shell (Zsh).";

```suggestion
    description = "Simple manager for abbreviations in Z shell (Zsh)";
```
Descriptions should not start with an article or end with punctation
