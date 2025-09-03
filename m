From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] previous: init at 3.9
Date: Wed, 03 Sep 2025 01:31:15 +0000
Message-ID: <439581.rc2317545171@nixpkgs.nixlore.dev>
In-Reply-To: <439581.patch.b0abc42b7fbb@nixpkgs.nixlore.dev>
References: <439581@nixpkgs.nixlore.dev> <439581.patch.b0abc42b7fbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439581#discussion_r2317545171
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/previous/package.nix b/pkgs/by-name/pr/previous/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +stdenv.mkDerivation {
> +  pname = "previous";
> +  version = "3.9-unstable-2025-09-02";
> +
> +  src = fetchsvn {
> +    url = "svn://svn.code.sf.net/p/previous/code/trunk";
> +    rev = revision;
> +    sha256 = "sha256-/uAcYwWgGPFVlH6Klp5BXxnVdoBI30FZjmDqQRUEofM=";

```suggestion
    hash = "sha256-/uAcYwWgGPFVlH6Klp5BXxnVdoBI30FZjmDqQRUEofM=";
```
