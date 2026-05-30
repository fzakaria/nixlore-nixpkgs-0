From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-csp-collector: 0.0.17 -> 0.0.22
Date: Sat, 30 May 2026 07:58:45 +0000
Message-ID: <525812.rc3328427194@nixpkgs.nixlore.dev>
In-Reply-To: <525812.patch.4e6803508679@nixpkgs.nixlore.dev>
References: <525812@nixpkgs.nixlore.dev> <525812.patch.4e6803508679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525812#discussion_r3328427194
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-csp-collector/package.nix b/pkgs/by-name/go/go-csp-collector/package.nix
> @@ -10,16 +10,16 @@
>  
>  buildGoModule.override { go = go_1_26; } (finalAttrs: {

```suggestion
buildGoModule (finalAttrs: {
```
