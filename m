From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alvr: use ffmpeg_6 with patches from alvr source
Date: Thu, 09 Apr 2026 20:17:13 +0000
Message-ID: <508407.rc3060420646@nixpkgs.nixlore.dev>
In-Reply-To: <508407.patch.a15689bc0d0c@nixpkgs.nixlore.dev>
References: <508407@nixpkgs.nixlore.dev> <508407.patch.a15689bc0d0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508407#discussion_r3060420646
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alvr/ffmpeg.nix b/pkgs/by-name/al/alvr/ffmpeg.nix
> @@ -0,0 +1,33 @@
> [...]
> +(ffmpeg_6.override {
> +  inherit version;
> +
> +  source = fetchgit {
> +    url = "https://git.ffmpeg.org/ffmpeg.git";
> +    rev = "n${version}";
> +    hash = "sha256-RVbgsafIbeUUNXmUbDQ03ZN42oaUo0njqROo7KOQgv0=";
> +  };

You can simply pass version and hash to ffmpeg.
