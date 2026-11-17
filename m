From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] greenlight-stream: init at 2.4.2
Date: Tue, 17 Nov 2026 22:40:41 +0000
Message-ID: <521460.rc4606772843@nixpkgs.nixlore.dev>
In-Reply-To: <521460.patch.519d3dbfb8e8@nixpkgs.nixlore.dev>
References: <521460@nixpkgs.nixlore.dev> <521460.patch.519d3dbfb8e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521460#discussion_r4606772843
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/greenlight-stream/package.nix b/pkgs/by-name/gr/greenlight-stream/package.nix
> @@ -0,0 +1,159 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "greenlight-stream";
> +  version = "baa4072";
> +
> +  src = fetchFromGitHub {
> +    owner = "unknownskl";
> +    repo = "greenlight";
> +    rev = "${finalAttrs.version}";

```suggestion
    rev = "baa4072cbe1583e76b6271a82e8eda7d46fcf9b9";
```
