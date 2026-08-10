From: "nelind3" <nelind3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchFromTangled: init
Date: Mon, 10 Aug 2026 12:29:44 +0000
Message-ID: <551110.rc3749465339@nixpkgs.nixlore.dev>
In-Reply-To: <551110.patch.585f28f4dd72@nixpkgs.nixlore.dev>
References: <551110@nixpkgs.nixlore.dev> <551110.patch.585f28f4dd72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551110#discussion_r3749465339
X-GitHub-Login: nelind3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/build-helpers/fetchers.chapter.md b/doc/build-helpers/fetchers.chapter.md
> @@ -988,6 +988,20 @@ fetchRadiclePatch {
>  }
>  ```
>  
> +## `fetchFromTangled` {#fetchfromtangled}
> +
> +This is to be used with tangled repositories. `fetchFromTangled` works with
> +very similar arguments to `fetchFromGithub`. However, instead of a `owner` and
> +`repo`, a `did` argument is expected.

perhaps a bit of text explaining how to get the repo DID? im not sure tangled surfaces it enough so that your average tangled user will know how to get. just mentioning the "use permalink" option in the clone drop down should be enough i think
