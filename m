From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] crystal_1_18: init at 1.18.2
Date: Wed, 22 Oct 2025 11:08:35 +0000
Message-ID: <453209.rc2451723952@nixpkgs.nixlore.dev>
In-Reply-To: <453209.patch.78021c7da86d@nixpkgs.nixlore.dev>
References: <453209@nixpkgs.nixlore.dev> <453209.patch.78021c7da86d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453209#discussion_r2451723952
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/invidious/package.nix b/pkgs/by-name/in/invidious/package.nix
> @@ -27,6 +27,7 @@
>  let
>    # normally video.js is downloaded at build time
>    videojs = callPackage ./videojs.nix { inherit versions; };
> +  crystal = crystal_1_17;

```suggestion
  crystal = crystal_1_16;
```

It appears that Version 1.16 is the most suitable version until the following upstream issues are resolved.

- https://github.com/iv-org/invidious/pull/5517
- https://github.com/iv-org/invidious/pull/5338
