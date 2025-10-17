From: "h0nIg" <h0nIg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ffmpeg: small refactor
Date: Fri, 17 Oct 2025 13:19:21 +0000
Message-ID: <437595.c3415597759@nixpkgs.nixlore.dev>
In-Reply-To: <437595@nixpkgs.nixlore.dev>
References: <437595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437595#issuecomment-3415597759
X-GitHub-Login: h0nIg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jopejoe1 is this related to this PR?
```
error: Cannot build '/nix/store/7ijd7mkjpwn0zycjma6218k9ys6gl31h-source.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/gas99zdgzjzzyaq08qk57nj5c26q2jdr-source
       Last 11 log lines:
       >
       > trying https://code.ffmpeg.org/FFmpeg/FFmpeg/archive/refs/tags/n7.1.1.tar.gz
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       > 100  4189    0  4189    0     0    99k      0 --:--:-- --:--:-- --:--:--  102k
       > unpacking source archive /build/download.tar.gz
       >
       > gzip: stdin: not in gzip format
       > tar: Child returned status 1
       > tar: Error is not recoverable: exiting now
       > do not know how to unpack source archive /build/download.tar.gz
       For full logs, run:
         nix log /nix/store/7ijd7mkjpwn0zycjma6218k9ys6gl31h-source.drv
```
