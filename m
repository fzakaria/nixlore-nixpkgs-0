From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] still: init at 0.0.7
Date: Thu, 06 Nov 2025 18:46:52 +0000
Message-ID: <453779.rc2500383175@nixpkgs.nixlore.dev>
In-Reply-To: <453779.patch.b7767d1011b9@nixpkgs.nixlore.dev>
References: <453779@nixpkgs.nixlore.dev> <453779.patch.b7767d1011b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453779#discussion_r2500383175
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/still/package.nix b/pkgs/by-name/st/still/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    tag = "v${version}";
> +    hash = "sha256-tPDPEUBVfNNnTULRNuqyshfvjb1otiko3KlsAj46qRY=";
> +  };
> +
> +  buildInputs = [
> +    pixman
> +    kdePackages.wayland
> +    kdePackages.wayland-protocols

`wayland` and `wayland-protocols` are available in the toplevel scope, is there a reason we're getting those from `kdePackage`?
