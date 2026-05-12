From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusd: init at 3.3.0
Date: Tue, 12 May 2026 00:23:25 +0000
Message-ID: <516083.rc3222938497@nixpkgs.nixlore.dev>
In-Reply-To: <516083.patch.2a20600f69a6@nixpkgs.nixlore.dev>
References: <516083@nixpkgs.nixlore.dev> <516083.patch.2a20600f69a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516083#discussion_r3222938497
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusd/package.nix b/pkgs/by-name/ne/nexusd/package.nix
> @@ -0,0 +1,30 @@
> [...]
> +  pname = "nexusd";
> +  version = "3.3.0";
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "gammazero";
> +    repo = "nexus";
> +    rev = "v${finalAttrs.version}";

nit

```suggestion
    tag = "v${finalAttrs.version}";
```
