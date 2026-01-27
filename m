From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] earbuds: 0.1.9-unstable-2024-06-28 -> 0.2.0
Date: Tue, 27 Jan 2026 20:40:16 +0000
Message-ID: <473215.rc2733745613@nixpkgs.nixlore.dev>
In-Reply-To: <473215.rc2639061689@nixpkgs.nixlore.dev>
References: <473215@nixpkgs.nixlore.dev> <473215.rc2639061689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473215#discussion_r2733745613
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/earbuds/package.nix b/pkgs/by-name/ea/earbuds/package.nix
> @@ -11,21 +11,16 @@
> [...]
> +  version = "0.2.0";
>  
>    src = fetchFromGitHub {
>      owner = "JojiiOfficial";
>      repo = "LiveBudsCli";
> -    rev = "df46706e44fa9e7de355b11eab4cc850efe968a3";
> -    hash = "sha256-IEor7aZnwCA6Rg2gXIYSQ65hV/jJOKehujOSZnVzVis=";
> +    rev = "ba71146858bc9bcf2574d380327a8b3828916b04";

for fetchFromGitHub, tag should be used instead. 

```suggestion
    tag = "v${version}";
```
