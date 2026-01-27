From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: leave comment why ffmpeg was pinned
Date: Tue, 27 Jan 2026 00:20:00 +0000
Message-ID: <483790.rc2729766809@nixpkgs.nixlore.dev>
In-Reply-To: <483790.rc2726005421@nixpkgs.nixlore.dev>
References: <483790@nixpkgs.nixlore.dev> <483790.rc2726005421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483790#discussion_r2729766809
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
> @@ -11,7 +11,7 @@
>    writeText,
>  
>    ## various stuff that can be plugged in
> -  ffmpeg_7,

I was talking about libva, as in VA-API, not libav.
