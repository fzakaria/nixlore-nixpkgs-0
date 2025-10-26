From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grok-cli: init at 0.0.33
Date: Sun, 26 Oct 2025 07:11:48 +0000
Message-ID: <455196.rc2463229180@nixpkgs.nixlore.dev>
In-Reply-To: <455196.patch.7f7f46cedd1a@nixpkgs.nixlore.dev>
References: <455196@nixpkgs.nixlore.dev> <455196.patch.7f7f46cedd1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455196#discussion_r2463229180
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/grok-cli/package.nix b/pkgs/by-name/gr/grok-cli/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +buildNpmPackage rec {
> +  pname = "grok-cli";
> +  version = "0.0.33";
> +
> +  src = fetchFromGitHub {
> +    owner = "superagent-ai";
> +    repo = "grok-cli";
> +    rev = "@vibe-kit/grok-cli@${version}";

tag is preferred [Nixpkgs Reference](https://nixos.org/manual/nixpkgs/unstable/#fetchfromgithub)

```suggestion
    tag = "@vibe-kit/grok-cli@${version}";
```
