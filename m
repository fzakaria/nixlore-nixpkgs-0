From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] previous: init at 3.9
Date: Wed, 03 Sep 2025 01:38:58 +0000
Message-ID: <439581.rc2317553240@nixpkgs.nixlore.dev>
In-Reply-To: <439581.patch.b0abc42b7fbb@nixpkgs.nixlore.dev>
References: <439581@nixpkgs.nixlore.dev> <439581.patch.b0abc42b7fbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439581#discussion_r2317553240
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/previous/package.nix b/pkgs/by-name/pr/previous/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +}:
> +
> +let
> +  revision = "1667";
> +in
> +stdenv.mkDerivation {
> +  pname = "previous";
> +  version = "3.9-unstable-2025-09-02";

[Revision 1667](https://sourceforge.net/p/previous/code/1667/) was done on 2025-07-21

```suggestion
  version = "3.9-unstable-2025-07-21";
```
