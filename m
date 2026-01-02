From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-enum: init at 0.9.2
Date: Fri, 02 Jan 2026 09:20:55 +0000
Message-ID: <476140.rc2657192170@nixpkgs.nixlore.dev>
In-Reply-To: <476140.patch.b960356cff0a@nixpkgs.nixlore.dev>
References: <476140@nixpkgs.nixlore.dev> <476140.patch.b960356cff0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476140#discussion_r2657192170
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/go-enum/package.nix b/pkgs/by-name/go/go-enum/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +buildGoModule rec {
> +  pname = "go-enum";
> +  version = "0.9.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "abice";
> +    repo = "go-enum";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
