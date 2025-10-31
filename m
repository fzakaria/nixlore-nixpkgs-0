From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd-credsubst: init at 0.1.0
Date: Fri, 31 Oct 2025 09:55:10 +0000
Message-ID: <456232.rc2480810895@nixpkgs.nixlore.dev>
In-Reply-To: <456232.patch.5d4760c8bb8f@nixpkgs.nixlore.dev>
References: <456232@nixpkgs.nixlore.dev> <456232.patch.5d4760c8bb8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456232#discussion_r2480810895
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/systemd-credsubst/package.nix b/pkgs/by-name/sy/systemd-credsubst/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +}:
> +rustPlatform.buildRustPackage rec {
> +  pname = "systemd-credsubst";
> +  version = "0.1.0";
> +  src = fetchFromGitHub {
> +    owner = "yaxitech";
> +    repo = "systemd-credsubst";
> +    rev = "v${version}";

```suggestion
    tag = "v${version}";
```
