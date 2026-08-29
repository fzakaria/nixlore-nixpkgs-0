From: "ShowhyT" <ShowhyT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] digilent: init waveforms and adept
Date: Sat, 29 Aug 2026 19:46:52 +0000
Message-ID: <557780.c5464484731@nixpkgs.nixlore.dev>
In-Reply-To: <557780@nixpkgs.nixlore.dev>
References: <557780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557780#issuecomment-5464484731
X-GitHub-Login: ShowhyT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Quick question: why don't we just fetch the files directly from the URLs? We can also add arm64 support while we're at it:
> > https://files.digilent.com/Software/Adept2%20Runtime/2.30.1/digilent.adept.runtime_2.30.1_amd64.deb
> > https://files.digilent.com/Software/Adept2%20Runtime/2.30.1/digilent.adept.runtime_2.30.1_arm64.deb
> > https://files.digilent.com/Software/Waveforms/3.25.1/digilent.waveforms_3.25.1_amd64.deb
> > https://files.digilent.com/Software/Waveforms/3.25.1/digilent.waveforms_3.25.1_arm64.deb
> 
> How did you find those links? I looked for ages and couldn't find download links that didn't go through Digilents authentication.
> 
> _Edit:_ Of course I will use them. Thanks a million!

Glad they help! I actually found them by checking the PKGBUILD over on the AUR:

https://aur.archlinux.org/packages/digilent.adept.runtime
