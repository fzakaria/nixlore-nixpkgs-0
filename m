From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-pray: init at 0.1.13
Date: Fri, 29 Aug 2025 03:27:59 +0000
Message-ID: <437976.rc2309035538@nixpkgs.nixlore.dev>
In-Reply-To: <437976.r3167221370@nixpkgs.nixlore.dev>
References: <437976@nixpkgs.nixlore.dev> <437976.r3167221370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437976#discussion_r2309035538
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-pray/package.nix b/pkgs/by-name/go/go-pray/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +buildGoModule (finalAttrs: {
> +  pname = "go-pray";
> +  version = "0.1.13";
> +
> +  src = fetchFromGitHub {
> +    owner = "0xzer0x";
> +    repo = "go-pray";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
