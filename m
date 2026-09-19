From: "ShowhyT" <ShowhyT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zennotes-desktop: 2.45.0 -> 2.57.0
Date: Sat, 19 Sep 2026 14:10:36 +0000
Message-ID: <561418.rc4053407578@nixpkgs.nixlore.dev>
In-Reply-To: <561418.patch.45edcdc1e3c5@nixpkgs.nixlore.dev>
References: <561418@nixpkgs.nixlore.dev> <561418.patch.45edcdc1e3c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561418#discussion_r4053407578
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zennotes-desktop/package.nix b/pkgs/by-name/ze/zennotes-desktop/package.nix
> @@ -13,14 +13,14 @@
> [...]
> +  npmDepsHash = "sha256-GGxUxmpRpsgP/TonHhKgOhRn14nDD0IG9/zd0U1512w=";
>  
>    src = fetchFromGitHub {
>      owner = "ZenNotes";
>      repo = "zennotes";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-/HoSAgt7INT5Hharc+ltb2ya8InAuZmhS8Tmftl0VOo=";
> +    hash = "sha256-JNGMwgkFPpYmxACLgxn8hbVt9FGbZnAgncsR1ZIOQ9A=";

```suggestion
    hash = "sha256-sEvuhG+mIqUPAkviq61mbtiK4SB+dNSJAVbAMQymmhI=";
```
