From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] earbuds: 0.1.9-unstable-2024-06-28 -> 0.2.0
Date: Mon, 22 Dec 2025 08:27:58 +0000
Message-ID: <473215.rc2639061689@nixpkgs.nixlore.dev>
In-Reply-To: <473215.patch.9e6f71856a18@nixpkgs.nixlore.dev>
References: <473215@nixpkgs.nixlore.dev> <473215.patch.9e6f71856a18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473215#discussion_r2639061689
X-GitHub-Login: copilot-pull-request-reviewer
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

For stable releases, it's recommended to use the tag name instead of a commit hash. Consider changing this to `rev = "v0.2.0";` which makes it clearer which version is being packaged and easier to verify against the upstream repository.
```suggestion
    rev = "v0.2.0";
```
