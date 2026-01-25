From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: leave comment why ffmpeg was pinned
Date: Sun, 25 Jan 2026 23:09:29 +0000
Message-ID: <483790.rc2726005421@nixpkgs.nixlore.dev>
In-Reply-To: <483790.patch.89d1dbbed8f1@nixpkgs.nixlore.dev>
References: <483790@nixpkgs.nixlore.dev> <483790.patch.89d1dbbed8f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483790#discussion_r2726005421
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

If this is versioned, it was intentionally pinned at some point. Have you verified that all versions of firefox are capable of handling this version of ffmpeg? Especially ESR might not.
