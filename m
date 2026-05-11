From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rt-cli: init at 0.1.9
Date: Mon, 11 May 2026 16:09:34 +0000
Message-ID: <494391.rc3220379368@nixpkgs.nixlore.dev>
In-Reply-To: <494391.patch.90add3310f70@nixpkgs.nixlore.dev>
References: <494391@nixpkgs.nixlore.dev> <494391.patch.90add3310f70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494391#discussion_r3220379368
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rt/rt-cli/package.nix b/pkgs/by-name/rt/rt-cli/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-LN/5qSLpFZqiZrMPufPbCvjb9dRTewxROb03thPXVhk=";
> +
> +  meta = {
> +    description = "Run tasks interactively, no matter task runners";
> +    homepage = "https://github.com/unvalley/rt";
> +    changelog = "https://github.com/unvalley/rt/releases/tag/v${version}";

```suggestion
    changelog = "https://github.com/unvalley/rt/releases/tag/v${finalAttrs.version}";
```
