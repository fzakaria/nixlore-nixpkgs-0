From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python313Packages.jeepney installCheck fails on darwin: dbus-run-session / DBUS_LAUNCHD_SESSION_BUS_SOCKET
Date: Tue, 24 Feb 2026 20:41:37 +0000
Message-ID: <493775.c3954618167@nixpkgs.nixlore.dev>
In-Reply-To: <493775@nixpkgs.nixlore.dev>
References: <493775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493775#issuecomment-3954618167
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Relevant:
https://github.com/NixOS/nixpkgs/pull/485980
https://github.com/NixOS/nixpkgs/pull/493677

For now you could try using `yt-dlp` from stable

I was able to download a YouTube video with `yt-dlp` from stable:

```bash
$ nix run github:NixOS/nixpkgs/nixos-25.11#yt-dlp -- https://www.youtube.com/watch?v=VCrFaRsezGo
[youtube] Extracting URL: https://www.youtube.com/watch?v=VCrFaRsezGo
[youtube] VCrFaRsezGo: Downloading webpage
[youtube] VCrFaRsezGo: Downloading android vr player API JSON
[youtube] VCrFaRsezGo: Downloading web safari player API JSON
[youtube] VCrFaRsezGo: Downloading player 251ca12e-tv
[youtube] [jsc:deno] Solving JS challenges using deno
[youtube] VCrFaRsezGo: Downloading m3u8 information
[info] VCrFaRsezGo: Downloading 1 format(s): 399+251
[download] Destination: Alysa Liu's FABULOUS gold medal-winning free skate ｜ Winter Olympics 2026 ｜ NBC Sports [VCrFaRsezGo].f399.mp4
[download] 100% of  103.56MiB in 00:00:05 at 17.35MiB/s
[download] Destination: Alysa Liu's FABULOUS gold medal-winning free skate ｜ Winter Olympics 2026 ｜ NBC Sports [VCrFaRsezGo].f251.webm
[download] 100% of    6.45MiB in 00:00:00 at 7.00MiB/s
[Merger] Merging formats into "Alysa Liu's FABULOUS gold medal-winning free skate ｜ Winter Olympics 2026 ｜ NBC Sports [VCrFaRsezGo].webm"
Deleting original file Alysa Liu's FABULOUS gold medal-winning free skate ｜ Winter Olympics 2026 ｜ NBC Sports [VCrFaRsezGo].f251.webm (pass -k to keep)
Deleting original file Alysa Liu's FABULOUS gold medal-winning free skate ｜ Winter Olympics 2026 ｜ NBC Sports [VCrFaRsezGo].f399.mp4 (pass -k to keep)
```
