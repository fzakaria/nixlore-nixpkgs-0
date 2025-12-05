From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: pycharm/idea unified builds; deprecate writerside & aqua
Date: Fri, 05 Dec 2025 13:41:43 +0000
Message-ID: <466331.rc2592736567@nixpkgs.nixlore.dev>
In-Reply-To: <466331.rc2592712771@nixpkgs.nixlore.dev>
References: <466331@nixpkgs.nixlore.dev> <466331.rc2592712771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466331#discussion_r2592736567
X-GitHub-Login: theCapypara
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

If you look at the full PR diff you can see that I didn't actually remove a maintainer, this was just an artifact of rebasing, because since opening this PR this reviewer was removed and since I added a new IDE into the list, it still had them in it. I'll squash this commit together with the fmt/wording commits, then it should be less confusing.
