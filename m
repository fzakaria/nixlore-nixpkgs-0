From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nginx-ui: init at 2.1.17
Date: Mon, 21 Jul 2025 02:23:55 +0000
Message-ID: <427034.rc2218080759@nixpkgs.nixlore.dev>
In-Reply-To: <427034.patch.008779d56dd8@nixpkgs.nixlore.dev>
References: <427034@nixpkgs.nixlore.dev> <427034.patch.008779d56dd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427034#discussion_r2218080759
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ng/nginx-ui/package.nix b/pkgs/by-name/ng/nginx-ui/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +buildGoModule (finalAttrs: {
> +  pname = "nginx-ui";
> +  version = "2.1.13";
> +
> +  src = fetchFromGitHub {
> +    owner = "0xJacky";
> +    repo = "nginx-ui";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
