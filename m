From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bilibili-video-downloader: init at 0.2.1
Date: Fri, 13 Nov 2026 17:05:40 +0000
Message-ID: <576176.rc4566281090@nixpkgs.nixlore.dev>
In-Reply-To: <576176.patch.4f575beba1f4@nixpkgs.nixlore.dev>
References: <576176@nixpkgs.nixlore.dev> <576176.patch.4f575beba1f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576176#discussion_r4566281090
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bilibili-video-downloader/package.nix b/pkgs/by-name/bi/bilibili-video-downloader/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +    Icon=bilibili-video-downloader
> +    Type=Application
> +    Terminal=false
> +    Categories=Video;
> +    EOF
> +  '';
> +
> +  meta = with lib; {

```suggestion
  meta = {
```
