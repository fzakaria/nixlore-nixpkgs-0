From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compress-pptx: init at 1.3.1
Date: Mon, 30 Mar 2026 21:52:38 +0000
Message-ID: <496652.rc3012377507@nixpkgs.nixlore.dev>
In-Reply-To: <496652.rc2954834396@nixpkgs.nixlore.dev>
References: <496652@nixpkgs.nixlore.dev> <496652.rc2954834396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496652#discussion_r3012377507
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/compress-pptx/package.nix b/pkgs/by-name/co/compress-pptx/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    tqdm
> +  ];
> +
> +  buildInputs = with pkgs; [
> +    ffmpeg
> +    imagemagick
> +  ];
> +

Relevant.
