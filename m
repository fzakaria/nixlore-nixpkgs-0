From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] endcord: init at 1.4.2
Date: Fri, 29 May 2026 20:03:36 +0000
Message-ID: <521999.rc3326651221@nixpkgs.nixlore.dev>
In-Reply-To: <521999.patch.8d89ab2e4df5@nixpkgs.nixlore.dev>
References: <521999@nixpkgs.nixlore.dev> <521999.patch.8d89ab2e4df5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521999#discussion_r3326651221
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/endcord/package.nix b/pkgs/by-name/en/endcord/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +python313Packages.buildPythonApplication (finalAttrs: {
> +  pname = "endcord";
> +  version = "1.4.2";
> +  src = fetchFromGitHub {
> +    owner = "sparklost";
> +    repo = "endcord";
> +    tag = "${finalAttrs.version}";
> +    sha256 = "sha256-YY9NRK5ZXH5Ry7FCGQ158AySRcPwr+jNh2QrcP1YlV4=";

```suggestion
    hash = "sha256-YY9NRK5ZXH5Ry7FCGQ158AySRcPwr+jNh2QrcP1YlV4=";
```
