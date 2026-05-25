From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dracut: 059 -> 111
Date: Mon, 25 May 2026 22:57:38 +0000
Message-ID: <512485.rc3300230960@nixpkgs.nixlore.dev>
In-Reply-To: <512485.patch.92eda65330c6@nixpkgs.nixlore.dev>
References: <512485@nixpkgs.nixlore.dev> <512485.patch.92eda65330c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512485#discussion_r3300230960
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/dracut/package.nix b/pkgs/by-name/dr/dracut/package.nix
> @@ -110,10 +111,10 @@ stdenv.mkDerivation (finalAttrs: {
>    passthru.updateScript = gitUpdater { };
>  
>    meta = {

```suggestion
  meta = {
    changelog = "https://github.com/dracut-ng/dracut/blob/${finalAttrs.src.tag}/NEWS.md';
```
