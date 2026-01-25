From: "tecosaur" <tecosaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slimserver: fix perl 5.42 runtime compatibility
Date: Sun, 25 Jan 2026 16:16:08 +0000
Message-ID: <477286.c3796887980@nixpkgs.nixlore.dev>
In-Reply-To: <477286@nixpkgs.nixlore.dev>
References: <477286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477286#issuecomment-3796887980
X-GitHub-Login: tecosaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have noticed that since this update the large view album cover (in "playing") is no longer shown.

Looking at the logs I see a bunch of:
```
Unable to read image tag from /data/media/music/MUTEMATH/Vitals/01-01 Joy Rides.flac: Can't locate object method "_scan" via package "Audio::Scan" at /nix/store/mazwx8y5rrxfq3zvy7wrq592rpndalz4-perl5.42.0-slimserver-9.0.3/lib/Audio/Scan.pm line 75, <GEN42> line 1.
```
