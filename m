From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openjdk25: init at 25+36
Date: Fri, 26 Sep 2025 15:12:43 +0000
Message-ID: <446346.rc2382716556@nixpkgs.nixlore.dev>
In-Reply-To: <446346.rc2382661436@nixpkgs.nixlore.dev>
References: <446346@nixpkgs.nixlore.dev> <446346.rc2382661436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446346#discussion_r2382716556
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openjfx/25/source.json b/pkgs/by-name/op/openjfx/25/source.json
> @@ -0,0 +1,6 @@
> +{
> +  "hash": "sha256-O8ogDcM/YYYwFmYqglc48m11lcbjqxeYbjsB6crY1bU=",
> +  "owner": "openjdk",
> +  "repo": "jfx25u",
> +  "rev": "refs/tags/25+29"

-ga and +29 point to the same commit, so I think the tag which follows the usual versioning makes more sense
