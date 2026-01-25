From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fence: init at 0.1.32
Date: Sun, 25 Jan 2026 01:43:59 +0000
Message-ID: <481033.rc2724766121@nixpkgs.nixlore.dev>
In-Reply-To: <481033.patch.927feee4f2ce@nixpkgs.nixlore.dev>
References: <481033@nixpkgs.nixlore.dev> <481033.patch.927feee4f2ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481033#discussion_r2724766121
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/fence/package.nix b/pkgs/by-name/fe/fence/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +buildGoModule (finalAttrs: {
> +  pname = "fence";
> +  version = "0.1.14";
> +
> +  src = fetchFromGitHub {
> +    owner = "Use-Tusk";
> +    repo = "fence";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
