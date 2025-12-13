From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python3Packages.{langchain,langgraph,langsmith}*: update
Date: Sat, 13 Dec 2025 04:32:19 +0000
Message-ID: <469718.rc2616060458@nixpkgs.nixlore.dev>
In-Reply-To: <469718.rc2615841572@nixpkgs.nixlore.dev>
References: <469718@nixpkgs.nixlore.dev> <469718.rc2615841572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469718#discussion_r2616060458
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymongo-search-utils/default.nix b/pkgs/development/python-modules/pymongo-search-utils/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +  pythonImportsCheck = [
> +    "pymongo_search_utils"
> +  ];
> +
> +  meta = {
> +    description = "Vector Search utilities for PyMongo";
> +    homepage = "https://github.com/mongodb-labs/pymongo-search-utils/releases/tag/${src.tag}";

Fixed
