From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sox_ng: init at 14.7.1.2
Date: Sun, 01 Mar 2026 03:51:26 +0000
Message-ID: <495412.c3979013469@nixpkgs.nixlore.dev>
In-Reply-To: <495412@nixpkgs.nixlore.dev>
References: <495412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495412#issuecomment-3979013469
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build options from the log:

```
BUILD OPTIONS
Debugging build............no
Distro name ...............not specified!
Dynamic loading support....yes
Pkg-config location........$(libdir)/pkgconfig
Stack smashing protection..strong
Play and rec symlinks......yes
Symlinks enabled...........yes
Replace sox................yes

OPTIONAL DEVICE DRIVERS
ao (Xiph)..................yes
alsa (Linux)...............yes
coreaudio (Mac OS X).......no
sndio (OpenBSD)............no
oss........................yes
pulseaudio.................yes
sunaudio...................no
waveaudio (MS-Windows).....no

OPTIONAL FILE FORMATS
amrnb......................yes
 dlopen amrnb..............no
amrwb......................yes
 dlopen amrwb..............no
flac.......................yes
gsm........................yes (in-tree)
lpc10......................yes (in-tree)
mp2/mp3....................yes
 id3tag....................yes
 lame......................no
 mad.......................yes
 dlopen mad................no
 twolame...................no
oggvorbis..................yes
opus.......................yes
sndfile....................yes
 dlopen sndfile............no
wavpack....................yes

OTHER OPTIONS
prefer curl to wget........no
dolbyb support.............yes (in-tree)
ebur128 support............yes (in-tree)
ffmpeg support.............yes
ladspa effects.............yes
magic support..............yes
png support................yes
FFTW support...............yes
speexdsp support...........yes
 dlopen speexdsp...........no
OpenMP support.............yes, -fopenmp
```

Not sure what `config.sox.enableLame` is about. I kept the name and mirrored it to `config.sox.enableTwolame`, hence why they are disabled in the summary.
