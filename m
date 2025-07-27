From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mixtool: init at 0-unstable-2025-07-07
Date: Sun, 27 Jul 2025 07:49:35 +0000
Message-ID: <428699.rc2233838087@nixpkgs.nixlore.dev>
In-Reply-To: <428699.patch.d54a67f53170@nixpkgs.nixlore.dev>
References: <428699@nixpkgs.nixlore.dev> <428699.patch.d54a67f53170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428699#discussion_r2233838087
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mixtool/package.nix b/pkgs/by-name/mi/mixtool/package.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +buildGoModule rec {
> +  pname = "mixtool";
> +  version = "unstable-2025-07-07";
> +
> +  src = fetchFromGitHub {
> +    owner = "monitoring-mixins";
> +    repo = pname;

```suggestion
    repo = "mixtool";
```
Never rely on tool and repo matching names. See Catppuccin org for counterexamples
