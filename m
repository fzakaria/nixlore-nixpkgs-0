From: "mcsimw" <mcsimw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fontconfig: fix allowBitmaps option with recent fontconfig versions
Date: Thu, 09 Oct 2025 21:29:10 +0000
Message-ID: <449715.c3387546991@nixpkgs.nixlore.dev>
In-Reply-To: <449715@nixpkgs.nixlore.dev>
References: <449715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449715#issuecomment-3387546991
X-GitHub-Login: mcsimw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Anyways that new file that's getting generated 70-no-bitmaps-except-emoji.conf has to be either removed or modified in some way for bitmap fonts to work on nixos (outside a tty session)
> 
> 
> 
> I'm not sure how fontconfig should be configured, but `70-no-bitmaps-except-emoji.conf` lies right next to `70-yes-bitmaps.conf` and these files are present both in 2.16 and 2.17 version of `fontconfig`

pretty sure I did not see `70-no-bitmaps-except-emoji.conf` in my filesystem in a generation from a few days ago.
