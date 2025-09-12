From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yt-dlp: dependencies issue
Date: Fri, 12 Sep 2025 11:37:50 +0000
Message-ID: <442115.c3284935988@nixpkgs.nixlore.dev>
In-Reply-To: <442115@nixpkgs.nixlore.dev>
References: <442115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442115#issuecomment-3284935988
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce this locally on unstable.

```
 ➜ nix-shell -p yt-dlp
...
 ➜ yt-dlp https://soundcloud.com/studiokolomna/18-heroic-trailer
[soundcloud] Extracting URL: https://soundcloud.com/studiokolomna/18-heroic-trailer
[soundcloud] studiokolomna/18-heroic-trailer: Downloading info JSON
[soundcloud] None: Downloading webpage
[soundcloud] None: Downloading webpage
[soundcloud] studiokolomna/18-heroic-trailer: Downloading info JSON
[soundcloud] 878215225: Downloading original download format info JSON
WARNING: [soundcloud] Original download format is only available for registered users. Use --cookies, --cookies-from-browser, --username and --password, --netrc-cmd, or --netrc (soundcloud) to provide account credentials. See  https://github.com/yt-dlp/yt-dlp/wiki/FAQ#how-do-i-pass-cookies-to-yt-dlp  for how to manually pass cookies
[soundcloud] 878215225: Downloading hls_aac format info JSON
[soundcloud] 878215225: Downloading hls_mp3 format info JSON
[soundcloud] 878215225: Downloading http_mp3 format info JSON
[soundcloud] 878215225: Downloading hls_opus format info JSON
[info] 878215225: Downloading 1 format(s): hls_aac_160k
[hlsnative] Downloading m3u8 manifest
[hlsnative] Total fragments: 18
[download] Destination: Heroic Trailer [878215225].m4a
[download] 100% of    3.46MiB in 00:00:00 at 7.70MiB/s
[FixupM4a] Correcting container of "Heroic Trailer [878215225].m4a"
```
