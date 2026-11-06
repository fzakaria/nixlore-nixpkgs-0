From: "VTimofeenko" <VTimofeenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] snowflake*: adopt
Date: Fri, 06 Nov 2026 21:57:42 +0000
Message-ID: <584076.rc4498053149@nixpkgs.nixlore.dev>
In-Reply-To: <584076.rc4494865051@nixpkgs.nixlore.dev>
References: <584076@nixpkgs.nixlore.dev> <584076.rc4494865051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584076#discussion_r4498053149
X-GitHub-Login: VTimofeenko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/snowflake-connector-python/default.nix b/pkgs/development/python-modules/snowflake-connector-python/default.nix
> @@ -152,6 +152,6 @@ buildPythonPackage rec {
>      homepage = "https://github.com/snowflakedb/snowflake-connector-python";
>      changelog = "https://github.com/snowflakedb/snowflake-connector-python/blob/${src.tag}/DESCRIPTION.md";
>      license = lib.licenses.asl20;
> -    maintainers = [ ];
> +    maintainers = with lib.maintainers; [ sarahec ];

Yes, please. I can do my own PR as a fast-follow or add this to the bump PR after I rebase it.
