From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beetsPackages.yearfixer: init at 0.0.5
Date: Sun, 27 Jul 2025 15:07:13 +0000
Message-ID: <427808.rc2234024349@nixpkgs.nixlore.dev>
In-Reply-To: <427808.patch.721b24413374@nixpkgs.nixlore.dev>
References: <427808@nixpkgs.nixlore.dev> <427808.patch.721b24413374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427808#discussion_r2234024349
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/beets/plugins/yearfixer.nix b/pkgs/tools/audio/beets/plugins/yearfixer.nix
> @@ -0,0 +1,51 @@
> [...]
> +  version = "0.0.5";
> +  pyproject = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "adamjakab";
> +    repo = "BeetsPluginYearFixer";
> +    rev = "v${version}";
> +    sha256 = "sha256-TDRkCihp+hB33e9LCBpUye+KobpTPrDMutMa4zHJQ68=";

```suggestion
    tag = "v${version}";
    hash = "sha256-TDRkCihp+hB33e9LCBpUye+KobpTPrDMutMa4zHJQ68=";
```
