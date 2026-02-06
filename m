From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixhist: init at 1.0.0
Date: Fri, 06 Feb 2026 13:59:57 +0000
Message-ID: <485259.rc2774300336@nixpkgs.nixlore.dev>
In-Reply-To: <485259.patch.cbaf40d41211@nixpkgs.nixlore.dev>
References: <485259@nixpkgs.nixlore.dev> <485259.patch.cbaf40d41211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485259#discussion_r2774300336
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixhist/package.nix b/pkgs/by-name/ni/nixhist/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "nixhist";
> +  version = "1.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "daskladas";
> +    repo = "nixhist";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
