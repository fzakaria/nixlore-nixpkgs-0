From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] add upmpdcli (and dependencies)
Date: Sun, 05 Oct 2025 04:15:19 +0000
Message-ID: <438210.rc2404265695@nixpkgs.nixlore.dev>
In-Reply-To: <438210.patch.be7172b965c1@nixpkgs.nixlore.dev>
References: <438210@nixpkgs.nixlore.dev> <438210.patch.be7172b965c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438210#discussion_r2404265695
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/up/upmpdcli/package.nix b/pkgs/by-name/up/upmpdcli/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "upmpdcli";
> +  version = "1.9.5";
> +
> +  src = fetchgit {
> +    url = "https://framagit.org/medoc92/upmpdcli.git";
> +    rev = "upmpdcli-v${version}";
> +    sha256 = "sha256-Ai41slMaJlVnENRevelYdDIR6x4XCjh7l6IVIZbUV+s=";

```suggestion
    hash = "sha256-Ai41slMaJlVnENRevelYdDIR6x4XCjh7l6IVIZbUV+s=";
```
