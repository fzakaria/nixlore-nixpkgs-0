From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-relevant-history: 2022-09-15 -> 1.0.0
Date: Thu, 28 Aug 2025 15:20:11 +0000
Message-ID: <437324.rc2307764251@nixpkgs.nixlore.dev>
In-Reply-To: <437324.rc2303858184@nixpkgs.nixlore.dev>
References: <437324@nixpkgs.nixlore.dev> <437324.rc2303858184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437324#discussion_r2307764251
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/git-relevant-history/package.nix b/pkgs/by-name/gi/git-relevant-history/package.nix
> @@ -8,7 +8,7 @@
>  
>  python3.pkgs.buildPythonApplication {
>    pname = "git-relevant-history";
> -  version = "2022-09-15";
> +  version = "1.0.0";
>    format = "setuptools";
>    src = fetchFromGitHub {

I really don't know what the bot is doing here. The tag would be called [v1.0.0](https://github.com/rainlabs-eu/git-relevant-history/releases/tag/v1.0.0), so it wouldn't even work. Also in this case, we will stay at the unstable version, because it's newer by a year and hasn't been updated since.

Can we tell the bot to either
- ignore this package, or
- never "update" to older versions
- also fix the missing rev/sha update, I guess?
