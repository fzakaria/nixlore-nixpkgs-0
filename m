From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xdelta: 3.1.0 -> 3.2.2
Date: Mon, 09 Nov 2026 00:17:13 +0000
Message-ID: <585119.rc4508418939@nixpkgs.nixlore.dev>
In-Reply-To: <585119.patch.767503adaa3d@nixpkgs.nixlore.dev>
References: <585119@nixpkgs.nixlore.dev> <585119.patch.767503adaa3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585119#discussion_r4508418939
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xd/xdelta/package.nix b/pkgs/by-name/xd/xdelta/package.nix
> @@ -2,53 +2,44 @@
> [...]
>  
>    src = fetchFromGitHub {
> -    sha256 = "09mmsalc7dwlvgrda56s2k927rpl3a5dzfa88aslkqcjnr790wjy";
> -    rev = "v${finalAttrs.version}";
> -    repo = "xdelta-gpl";
>      owner = "jmacd";
> +    repo = "xdelta";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
