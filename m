From: "autrimpo" <autrimpo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gonic: 0.18.0 -> 0.19.0
Date: Sun, 12 Oct 2025 13:53:37 +0000
Message-ID: <451105.rc2424105643@nixpkgs.nixlore.dev>
In-Reply-To: <451105.patch.71828c56d0da@nixpkgs.nixlore.dev>
References: <451105@nixpkgs.nixlore.dev> <451105.patch.71828c56d0da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451105#discussion_r2424105643
X-GitHub-Login: autrimpo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/gonic/package.nix b/pkgs/by-name/go/gonic/package.nix
> @@ -20,20 +20,20 @@
> [...]
>      repo = "gonic";
>      rev = "v${version}";
> -    sha256 = "sha256-qWUADZntJg8722Kxt3z1cwIOTcjxS0PYC0RHzselkdI=";
> +    sha256 = "sha256-la3xBECo4zZfkp5BlXuUzFEUGtxMl8ZAQdwgjFXIuSM=";
>    };
>  
>    nativeBuildInputs = [ pkg-config ];
>    buildInputs = [

At leas this should be removed according to the release notes, I'll do a manual update PR
