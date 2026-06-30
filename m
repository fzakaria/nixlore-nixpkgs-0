From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: onlyoffice-documentserver
Date: Tue, 30 Jun 2026 07:43:13 +0000
Message-ID: <536824.c4841047795@nixpkgs.nixlore.dev>
In-Reply-To: <536824@nixpkgs.nixlore.dev>
References: <536824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536824#issuecomment-4841047795
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note: while it's a bit unintentional (and weird that stable 26.05 will be ahead for weeks), unstable/master will get fixed by not bumping the default icu in time, so it will succeed again soon:
https://hydra.nixos.org/build/333482432
