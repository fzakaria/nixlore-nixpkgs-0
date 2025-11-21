From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beszel: 0.14.1 -> 0.16.1
Date: Fri, 21 Nov 2025 03:03:00 +0000
Message-ID: <461325.rc2548385960@nixpkgs.nixlore.dev>
In-Reply-To: <461325.patch.a61d960fea20@nixpkgs.nixlore.dev>
References: <461325@nixpkgs.nixlore.dev> <461325.patch.a61d960fea20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461325#discussion_r2548385960
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beszel/package.nix b/pkgs/by-name/be/beszel/package.nix
> @@ -48,10 +48,10 @@ buildGoModule rec {
>  
>      sourceRoot = "${src.name}/internal/site";

```suggestion
    sourceRoot = "${src.name}/internal/site";
    
    __darwinAllowLocalNetworking = true;
```
