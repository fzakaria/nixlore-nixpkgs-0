From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipeform: init at 0.2.1
Date: Thu, 28 May 2026 15:54:29 +0000
Message-ID: <525194.rc3319050487@nixpkgs.nixlore.dev>
In-Reply-To: <525194.patch.ba4ffb966720@nixpkgs.nixlore.dev>
References: <525194@nixpkgs.nixlore.dev> <525194.patch.ba4ffb966720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525194#discussion_r3319050487
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pipeform/package.nix b/pkgs/by-name/pi/pipeform/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +buildGoModule (finalAttrs: {
> +  pname = "pipeform";
> +  version = "0.2.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "magodo";
> +    repo = "pipeform";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
