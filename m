From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] claude-code-acp: init at 0.4.5
Date: Mon, 29 Sep 2025 01:12:12 +0000
Message-ID: <447029.rc2386480894@nixpkgs.nixlore.dev>
In-Reply-To: <447029.patch.6e0d51b96438@nixpkgs.nixlore.dev>
References: <447029@nixpkgs.nixlore.dev> <447029.patch.6e0d51b96438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447029#discussion_r2386480894
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cl/claude-code-acp/package.nix b/pkgs/by-name/cl/claude-code-acp/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +buildNpmPackage rec {
> +  pname = "claude-code-acp";
> +  version = "0.4.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "zed-industries";
> +    repo = "claude-code-acp";
> +    rev = "v${version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
