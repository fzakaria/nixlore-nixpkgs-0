From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] undertalemodcli: init at 0.9.1.2
Date: Mon, 29 Jun 2026 22:29:00 +0000
Message-ID: <492872.rc3495058890@nixpkgs.nixlore.dev>
In-Reply-To: <492872.patch.2d0d6fdff39e@nixpkgs.nixlore.dev>
References: <492872@nixpkgs.nixlore.dev> <492872.patch.2d0d6fdff39e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492872#discussion_r3495058890
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/undertalemodcli/package.nix b/pkgs/by-name/un/undertalemodcli/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +}:
> +buildDotnetModule rec {
> +  pname = "undertalemodcli";
> +  version = "0.9.1.1";
> +  src = fetchFromGitHub {
> +    owner = "UnderminersTeam";
> +    repo = "UndertaleModTool";
> +    rev = version;

```suggestion
    tag = version;
```
