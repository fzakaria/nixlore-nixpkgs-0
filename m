From: "cterence" <cterence@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betteralign: init at 0.8.3
Date: Sun, 14 Dec 2025 09:59:22 +0000
Message-ID: <469257.rc2616888517@nixpkgs.nixlore.dev>
In-Reply-To: <469257.rc2616881145@nixpkgs.nixlore.dev>
References: <469257@nixpkgs.nixlore.dev> <469257.rc2616881145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469257#discussion_r2616888517
X-GitHub-Login: cterence
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/betteralign/package.nix b/pkgs/by-name/be/betteralign/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-Su0oXepXA17UAdDhIy8LCrSPxhlIDb5Fe4ZDgovrbLs=";
> +
> +  env.CGO_ENABLED = 0;
> +
> +  ldflags = [
> +    "-s -w -extldflags '-static'"

I copied it from upstream's [goreleaser config](https://github.com/dkorunic/betteralign/blob/346baa9c9dd024bfe55302c9d7d0ca46b2734c1c/.goreleaser.yml)
Do you think it's not needed ?
