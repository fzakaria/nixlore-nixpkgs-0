From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cropgui: init at 0.9
Date: Fri, 20 Feb 2026 22:55:54 +0000
Message-ID: <492579.rc2835408808@nixpkgs.nixlore.dev>
In-Reply-To: <492579.patch.f7a26fa27a90@nixpkgs.nixlore.dev>
References: <492579@nixpkgs.nixlore.dev> <492579.patch.f7a26fa27a90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492579#discussion_r2835408808
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cropgui/package.nix b/pkgs/by-name/cr/cropgui/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +  nativeBuildInputs = [
> +    makeWrapper
> +  ];
> +
> +  propagatedBuildInputs = with python3Packages; [
> +    pillow
> +    tkinter
> +  ];

```suggestion
  dependencies = with python3Packages; [
    pillow
    tkinter
  ];
```
