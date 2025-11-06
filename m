From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yt-dlp: will be broken soon
Date: Thu, 06 Nov 2025 12:43:35 +0000
Message-ID: <455290.c3497100101@nixpkgs.nixlore.dev>
In-Reply-To: <455290@nixpkgs.nixlore.dev>
References: <455290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455290#issuecomment-3497100101
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What is supposed to be broken? Downloading youtube works for my favorite test case. 

```
 ➜ ./result/bin/yt-dlp https://www.youtube.com/watch?v=OGc9W-_C9u0
[youtube] Extracting URL: https://www.youtube.com/watch?v=OGc9W-_C9u0
[youtube] OGc9W-_C9u0: Downloading webpage
[youtube] OGc9W-_C9u0: Downloading android sdkless player API JSON
[youtube] OGc9W-_C9u0: Downloading tv client config
[youtube] OGc9W-_C9u0: Downloading player 7dc3db36-main
[youtube] OGc9W-_C9u0: Downloading tv player API JSON
[youtube] OGc9W-_C9u0: Downloading web safari player API JSON
WARNING: [youtube] OGc9W-_C9u0: Signature extraction failed: Some formats may be missing
         player = https://www.youtube.com/s/player/7dc3db36/player_ias.vflset/en_US/base.js
         Please report this issue on  https://github.com/yt-dlp/yt-dlp/issues?q= , filling out the appropriate issue template. Confirm you are on the latest version using  yt-dlp -U
WARNING: [youtube] OGc9W-_C9u0: Some web_safari client https formats have been skipped as they are missing a url. YouTube is forcing SABR streaming for this client. See  https://github.com/yt-dlp/yt-dlp/issues/12482  for more details
WARNING: [youtube] OGc9W-_C9u0: Some web client https formats have been skipped as they are missing a url. YouTube is forcing SABR streaming for this client. See  https://github.com/yt-dlp/yt-dlp/issues/12482  for more details
[youtube] OGc9W-_C9u0: Downloading m3u8 information
[info] OGc9W-_C9u0: Downloading 1 format(s): 399+251
[download] Sleeping 4.00 seconds as required by the site...
[download] Destination: Bring Me The Horizon - Doomed (Live at the Royal Albert Hall) [OGc9W-_C9u0].f399.mp4
[download] 100% of   23.34MiB in 00:00:00 at 41.68MiB/s
[download] Destination: Bring Me The Horizon - Doomed (Live at the Royal Albert Hall) [OGc9W-_C9u0].f251.webm
[download] 100% of    6.63MiB in 00:00:00 at 139.64MiB/s
[Merger] Merging formats into "Bring Me The Horizon - Doomed (Live at the Royal Albert Hall) [OGc9W-_C9u0].webm"
Deleting original file Bring Me The Horizon - Doomed (Live at the Royal Albert Hall) [OGc9W-_C9u0].f399.mp4 (pass -k to keep)
Deleting original file Bring Me The Horizon - Doomed (Live at the Royal Albert Hall) [OGc9W-_C9u0].f251.webm (pass -k to keep)
```
