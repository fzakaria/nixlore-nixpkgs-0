From: "sand4rt" <sand4rt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimalender: init at 1.0.1
Date: Sat, 28 Nov 2026 10:19:17 +0000
Message-ID: <594293.rc4726553637@nixpkgs.nixlore.dev>
In-Reply-To: <594293.rc4726203766@nixpkgs.nixlore.dev>
References: <594293@nixpkgs.nixlore.dev> <594293.rc4726203766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594293#discussion_r4726553637
X-GitHub-Login: sand4rt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vimalender/package.nix b/pkgs/by-name/vi/vimalender/package.nix
> @@ -0,0 +1,38 @@
> [...]
> +    repo = "vimalender";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-6gg0M7zVe+b00ECstvetYBQfAF3SoS9H7cNrGJSU/bQ=";
> +  };
> +
> +  vendorHash = "sha256-uwBJAqN4sIepiiJf9lCDumLqfKJEowQO2tOiSWD3Fig=";
> +
> +  ldflags = [

fixed
