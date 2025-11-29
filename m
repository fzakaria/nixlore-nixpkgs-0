From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kodiPackages.sendtokodi: add deno to the kodi `PATH`
Date: Sat, 29 Nov 2025 20:18:38 +0000
Message-ID: <466014.c3591914660@nixpkgs.nixlore.dev>
In-Reply-To: <466014@nixpkgs.nixlore.dev>
References: <466014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466014#issuecomment-3591914660
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This feels nasty. Is it possible to substitute related paths in yt-dlp directly?

I agree in principle. And we can probably modify the following line to always offer/find deno https://github.com/yt-dlp/yt-dlp/blob/2025.11.12/yt_dlp/utils/_jsruntime.py#L50.
The right place to do that would be yt-dlp. @SuperSandro2000 would you be open to do that, so using yt-dlp as python dependency works with deno (when javascriptSupport is enabled)?
