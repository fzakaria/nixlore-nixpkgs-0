From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sing-box: support naive outbound
Date: Sun, 12 Apr 2026 16:14:52 +0000
Message-ID: <495515.rc3069715695@nixpkgs.nixlore.dev>
In-Reply-To: <495515.patch.726b971e8919@nixpkgs.nixlore.dev>
References: <495515@nixpkgs.nixlore.dev> <495515.patch.726b971e8919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495515#discussion_r3069715695
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cronet-go/package.nix b/pkgs/by-name/cr/cronet-go/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +  pname = "cronet-go";
> +  version = "147.0.7727.49-1-unstable-2026-04-10";
> +
> +  # nixpkgs-update: no auto update
> +  src = fetchFromGitHub {
> +    owner = "SagerNet";
> +    repo = "cronet-go";
> +    rev = "335e5bef5d88fc4474c9a70b865561f45a67de83";

Should we use a commit on the dev branch when they are releases?

https://github.com/SagerNet/cronet-go/releases/tag/143.0.7499.109-2
