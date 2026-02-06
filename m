From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] browser-sync: init at 3.0.3
Date: Fri, 06 Feb 2026 13:45:19 +0000
Message-ID: <487195.rc2774227815@nixpkgs.nixlore.dev>
In-Reply-To: <487195.patch.11ba0a3685bf@nixpkgs.nixlore.dev>
References: <487195@nixpkgs.nixlore.dev> <487195.patch.11ba0a3685bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487195#discussion_r2774227815
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/br/browser-sync/package.nix b/pkgs/by-name/br/browser-sync/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +buildNpmPackage rec {
> +  pname = "browser-sync";
> +  version = "3.0.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "BrowserSync";
> +    repo = "browser-sync";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
