From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chroncal: init at 0.7.12
Date: Sat, 22 Aug 2026 19:06:29 +0000
Message-ID: <555349.rc3836789752@nixpkgs.nixlore.dev>
In-Reply-To: <555349.patch.3ae1af9506ba@nixpkgs.nixlore.dev>
References: <555349@nixpkgs.nixlore.dev> <555349.patch.3ae1af9506ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555349#discussion_r3836789752
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chroncal/package.nix b/pkgs/by-name/ch/chroncal/package.nix
> @@ -0,0 +1,46 @@
> [...]
> +    repo = "chroncal";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-N3VHM5b06UNKBMGEi3txlm/XY+sq3ic+nCEAzugz+zs=";
> +  };
> +
> +  vendorHash = "sha256-kkorYX/WY/IHCAZExfkUVBxb8wl9kae8CWd+WVD9Q8k=";
> +
> +  nativeBuildInputs = [

```suggestion
  nativeCheckInputs = [
```
If it's just a test, will this do?
