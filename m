From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] niimblue: init at 0-unstable-2026-05-04
Date: Wed, 20 May 2026 19:51:46 +0000
Message-ID: <511882.rc3276749514@nixpkgs.nixlore.dev>
In-Reply-To: <511882.patch.ecf4b2b14b0d@nixpkgs.nixlore.dev>
References: <511882@nixpkgs.nixlore.dev> <511882.patch.ecf4b2b14b0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511882#discussion_r3276749514
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/niimblue/package.nix b/pkgs/by-name/ni/niimblue/package.nix
> @@ -0,0 +1,41 @@
> [...]
> +  pname = "niimblue";
> +  version = "0-unstable-2026-05-04";
> +
> +  src = fetchFromGitHub {
> +    owner = "MultiMote";
> +    repo = "niimblue";
> +    rev = "89aed31a5162b282d2100dd2c2e3d90584153e41";
> +    hash = "sha256-TOF/Ubq9W5FmEM7uILLqnVid4CqpRqICRlLYom/I8wc=";

```
hash = "sha256-3Vrph+AVBLDSlP29JfYrPBjmpBCiM+EtApthelEBggc=";
postFetch = ''
  ${lib.getExe npm-lockfile-fix} $out/package-lock.json
'';
```
