From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dte: init at 1.11.1
Date: Fri, 08 Aug 2025 03:31:13 +0000
Message-ID: <431127.rc2261857374@nixpkgs.nixlore.dev>
In-Reply-To: <431127.rc2260257760@nixpkgs.nixlore.dev>
References: <431127@nixpkgs.nixlore.dev> <431127.rc2260257760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431127#discussion_r2261857374
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dt/dte/package.nix b/pkgs/by-name/dt/dte/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "dte";
> +  version = "1.11.1";
> +
> +  src = fetchFromGitLab {
> +    owner = "craigbarnes";
> +    repo = "dte";
> +    tag = "v${finalAttrs.version}";

`finalAttrs` is the pattern that I see the most in Nixpkgs, therefore, I'm keeping the consistency.
