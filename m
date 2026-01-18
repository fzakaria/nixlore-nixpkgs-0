From: "maevii" <maevii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wivrn: update example config
Date: Sun, 18 Jan 2026 04:41:28 +0000
Message-ID: <480758.rc2702092038@nixpkgs.nixlore.dev>
In-Reply-To: <480758.patch.20d418693a97@nixpkgs.nixlore.dev>
References: <480758@nixpkgs.nixlore.dev> <480758.patch.20d418693a97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480758#discussion_r2702092038
X-GitHub-Login: maevii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/wivrn.nix b/nixos/modules/services/video/wivrn.nix
> @@ -131,19 +131,24 @@ in
>            default = { };
>            example = literalExpression ''
>              {
> -              scale = 0.5;
> -              bitrate = 100000000;
> -              encoders = [
> +              # upstream recommends not specifying an encoder unless you have reason.

```suggestion
              # upstream recommends not specifying an encoder unless you have a good reason.
```
