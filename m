From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tonearm: init at 1.1.0
Date: Fri, 30 Jan 2026 15:48:15 +0000
Message-ID: <482825.rc2746883246@nixpkgs.nixlore.dev>
In-Reply-To: <482825.patch.f7d667dde28a@nixpkgs.nixlore.dev>
References: <482825@nixpkgs.nixlore.dev> <482825.patch.f7d667dde28a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482825#discussion_r2746883246
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tonearm/package.nix b/pkgs/by-name/to/tonearm/package.nix
> @@ -0,0 +1,121 @@
> [...]
> +buildGoModule (finalAttrs: {
> +  pname = "tonearm";
> +  version = "1.0.1";
> +  src = fetchFromGitea {
> +    domain = "codeberg.org";
> +    owner = "dergs";
> +    repo = "Tonearm";
> +    rev = "v${finalAttrs.version}";

```suggestion
    tag = "v${finalAttrs.version}";
```
