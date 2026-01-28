From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: leave comment why ffmpeg was pinned
Date: Wed, 28 Jan 2026 21:40:05 +0000
Message-ID: <483790.rc2738729049@nixpkgs.nixlore.dev>
In-Reply-To: <483790.rc2726005421@nixpkgs.nixlore.dev>
References: <483790@nixpkgs.nixlore.dev> <483790.rc2726005421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483790#discussion_r2738729049
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
> @@ -11,7 +11,7 @@
>    writeText,
>  
>    ## various stuff that can be plugged in
> -  ffmpeg_7,

I don't know the details of the firefox packaging (perhaps @mweinelt can chime in) but what I did in ffmpeg was to introduce an explicit version parameter that sets the ABI level and the expressions make choices based on that.

The ffmpeg forks are expected to set this according to the version they're based on.
