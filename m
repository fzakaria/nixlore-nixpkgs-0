From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] figma-agent: 0.3.2-unstable-2024-11-16 -> 0.4.3
Date: Mon, 02 Feb 2026 21:30:20 +0000
Message-ID: <468087.rc2756180070@nixpkgs.nixlore.dev>
In-Reply-To: <468087.patch.d95cfad17c8e@nixpkgs.nixlore.dev>
References: <468087@nixpkgs.nixlore.dev> <468087.patch.d95cfad17c8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468087#discussion_r2756180070
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/figma-agent/package.nix b/pkgs/by-name/fi/figma-agent/package.nix
> @@ -2,37 +2,19 @@
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "neetly";
>      repo = "figma-agent-linux";
> -    rev = "6709a1b7ffcbfb227472d8f017bfbbda77ddca7d";
> -    sha256 = "sha256-Cq+ivyrj6wt7DEUM730BG44sMkpOMt4qxb+J3itVar4=";
> +    tag = finalAttrs.version;
> +    sha256 = "sha256-eP2C/u4CWdf7ABHdxapFcrmI1Un405wIHE0kpvz7y7A=";

```suggestion
    hash = "sha256-eP2C/u4CWdf7ABHdxapFcrmI1Un405wIHE0kpvz7y7A=";
```
