From: "SchahinRohani" <SchahinRohani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flyctl: 0.3.209 -> 0.4.15
Date: Thu, 26 Feb 2026 23:15:45 +0000
Message-ID: <473544.rc2861763020@nixpkgs.nixlore.dev>
In-Reply-To: <473544.rc2860678165@nixpkgs.nixlore.dev>
References: <473544@nixpkgs.nixlore.dev> <473544.rc2860678165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473544#discussion_r2861763020
X-GitHub-Login: SchahinRohani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flyctl/set-commit.patch b/pkgs/by-name/fl/flyctl/set-commit.patch
> @@ -0,0 +1,24 @@
> [...]
> + 		panic(err)
> +@@ -117,6 +120,9 @@ func UserAgent() string {
> + }
> + 
> + func Commit() string {
> ++	if commit != "" {
> ++		return commit
> ++	}

Removed the variable and the conditional and added your suggested substitute.
