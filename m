From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eigen_5: init at 5.0.1
Date: Tue, 16 Dec 2025 22:25:41 +0000
Message-ID: <446866.rc2624950024@nixpkgs.nixlore.dev>
In-Reply-To: <446866.patch.d3d4f91ff10f@nixpkgs.nixlore.dev>
References: <446866@nixpkgs.nixlore.dev> <446866.patch.d3d4f91ff10f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446866#discussion_r2624950024
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ei/eigen_5/package.nix b/pkgs/by-name/ei/eigen_5/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +  };
> +
> +  patches = [
> +    # merged upstream
> +    (fetchpatch {
> +      name = "fix-doc.patch";
> +      url = "https://gitlab.com/libeigen/eigen/-/merge_requests/2095.patch";
> +      hash = "sha256-/FSXhY+/ZRKfE/aIDAgP+DoNCtH8ikUItYGmfo+QH0E=";

```suggestion
      url = "https://gitlab.com/libeigen/eigen/-/commit/976f15ebca3f486902c3da4c98b8f92c3c4ed7a4.diff";
      hash = "";
```
use diff from gitlab which has full index enabled, also the merged commit url.
