From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] crystal_1_18: init at 1.18.2
Date: Wed, 22 Oct 2025 11:22:55 +0000
Message-ID: <453209.rc2451758684@nixpkgs.nixlore.dev>
In-Reply-To: <453209.patch.78021c7da86d@nixpkgs.nixlore.dev>
References: <453209@nixpkgs.nixlore.dev> <453209.patch.78021c7da86d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453209#discussion_r2451758684
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/invidious/package.nix b/pkgs/by-name/in/invidious/package.nix
> @@ -1,7 +1,7 @@
>  {
>    lib,
>    callPackage,
> -  crystal,
> +  crystal_1_17,

```suggestion
  crystal_1_16,
```

Also needed to update this line
