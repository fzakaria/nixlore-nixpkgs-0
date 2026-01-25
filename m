From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: leave comment why ffmpeg was pinned
Date: Sun, 25 Jan 2026 23:11:51 +0000
Message-ID: <483790.rc2726006833@nixpkgs.nixlore.dev>
In-Reply-To: <483790.patch.89d1dbbed8f1@nixpkgs.nixlore.dev>
References: <483790@nixpkgs.nixlore.dev> <483790.patch.89d1dbbed8f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483790#discussion_r2726006833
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
> +  ffmpeg-headless,

Headless is, as the name implies, for headless applications. Firefox is the most headed application on my system I think.

```suggestion
  ffmpeg_8,
```

(I also find it unlikely that this would actually reduce closure size of an actual desktop system closure as the additional dependencies will likely already be depended upon by other things. Actual measurements need to be taken in context using e.g. the minimal ISO as a reference.)
