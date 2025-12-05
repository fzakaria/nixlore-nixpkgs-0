From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: pycharm/idea unified builds; deprecate writerside & aqua
Date: Fri, 05 Dec 2025 13:33:23 +0000
Message-ID: <466331.rc2592712771@nixpkgs.nixlore.dev>
In-Reply-To: <466331.patch.2843a9ae458e@nixpkgs.nixlore.dev>
References: <466331@nixpkgs.nixlore.dev> <466331.patch.2843a9ae458e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466331#discussion_r2592712771
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/ides.json b/pkgs/applications/editors/jetbrains/ides.json
> @@ -73,7 +73,7 @@
>      "meta": {
>        "isOpenSource": false,
>        "description": "Java, Kotlin, Groovy and Scala IDE from Jetbrains",
> -      "maintainers": [ "edwtjo", "gytis-ivaskevicius", "steinybot", "tymscar" ],
> +      "maintainers": [ "edwtjo", "gytis-ivaskevicius", "tymscar" ],

I don't follow why rebasing would lead to updating the maintainers? Ideally the commit message would explain this.

Maybe this hints at an architectural issue unrelated to this PR; e.g. is this maintainers list kept in sync with another list elsewhere? If so, why not just use one canonical source rather than duplicating it?
