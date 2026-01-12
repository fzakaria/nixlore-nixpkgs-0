From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librelane: init at 3.0.0.dev47-unstable-2026-01-16
Date: Mon, 12 Jan 2026 15:39:09 +0000
Message-ID: <471712.rc2682818949@nixpkgs.nixlore.dev>
In-Reply-To: <471712.patch.8e17357b0a86@nixpkgs.nixlore.dev>
References: <471712@nixpkgs.nixlore.dev> <471712.patch.8e17357b0a86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471712#discussion_r2682818949
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/librelane/package.nix b/pkgs/by-name/li/librelane/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "librelane";
> +    repo = "librelane";
> +    rev = "f47ad8e8ef8d2abd648c79e4b7e32568f20951ea";
> +    hash = "sha256-TXM0oVOlfRZvNP6XObztpx30ddTiO4ije5WQS0+1bkM=";
> +  };
> +
> +  propagatedBuildInputs = with python3Packages; [

```suggestion
  dependencies = with python3Packages; [
```
