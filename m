From: "VTimofeenko" <VTimofeenko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] snowflake*: adopt
Date: Fri, 06 Nov 2026 16:27:47 +0000
Message-ID: <584076.rc4494865051@nixpkgs.nixlore.dev>
In-Reply-To: <584076.patch.f3084b10ab80@nixpkgs.nixlore.dev>
References: <584076@nixpkgs.nixlore.dev> <584076.patch.f3084b10ab80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584076#discussion_r4494865051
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

I can co-maintain this and sqlalchemy
