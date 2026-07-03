From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doc/manual: init example packaging guide
Date: Fri, 03 Jul 2026 10:20:13 +0000
Message-ID: <537480.rc3519206479@nixpkgs.nixlore.dev>
In-Reply-To: <537480.rc3519192271@nixpkgs.nixlore.dev>
References: <537480@nixpkgs.nixlore.dev> <537480.rc3519192271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537480#discussion_r3519206479
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/first-package.chapter.md b/doc/first-package.chapter.md
> @@ -0,0 +1,84 @@
> [...]
> +$ ./result/bin/pet --help
> +pet - Simple command-line snippet manager.
> +```
> +
> +`vendorHash` pins the fetched dependencies.
> +To find its value:
> +
> +1. Set `vendorHash` to an empty string `""`.

Empty string works equally. And we don't have to introduce `lib` and `fakeHash` 
I had `lib.fakeHash` first, but this adds more brainload to new users
