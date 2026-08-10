From: "isabelroses" <isabelroses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fetchFromTangled: init
Date: Mon, 10 Aug 2026 13:06:00 +0000
Message-ID: <551110.rc3749733783@nixpkgs.nixlore.dev>
In-Reply-To: <551110.rc3749465339@nixpkgs.nixlore.dev>
References: <551110@nixpkgs.nixlore.dev> <551110.rc3749465339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551110#discussion_r3749733783
X-GitHub-Login: isabelroses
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

i don't think this is worth documenting, the UI is generally subject to change and we don't seem to teach users how to get commit shas or any other values even in less conventional fetchers like `fetchFromRadicle`
