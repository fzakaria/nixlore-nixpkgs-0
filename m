From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steamvr-linux-fixes: init at 0.1.3
Date: Sun, 26 Apr 2026 08:10:58 +0000
Message-ID: <503456.rc3143192768@nixpkgs.nixlore.dev>
In-Reply-To: <503456.patch.09daa4363918@nixpkgs.nixlore.dev>
References: <503456@nixpkgs.nixlore.dev> <503456.patch.09daa4363918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503456#discussion_r3143192768
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steamvr-linux-fixes/package.nix b/pkgs/by-name/st/steamvr-linux-fixes/package.nix
> @@ -0,0 +1,82 @@
> [...]
> +}:
> +let
> +  version = "0.1.3";
> +in
> +stdenv.mkDerivation {
> +  pname = "steamvr-linux-fixes";
> +  inherit version;
> +  src = fetchFromGitHub {

```suggestion
  inherit version;
  
  src = fetchFromGitHub {
```
