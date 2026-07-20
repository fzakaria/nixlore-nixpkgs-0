From: "iamanaws" <iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: 8.15.0 -> 8.18.0
Date: Mon, 20 Jul 2026 00:31:54 +0000
Message-ID: <538739.c5017922568@nixpkgs.nixlore.dev>
In-Reply-To: <538739@nixpkgs.nixlore.dev>
References: <538739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538739#issuecomment-5017922568
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~tl;dr: _Yes_, I think it should be backportable~~
_Edit._ x86_64-darwin was dropped from unstable, so we will require to do manual backports

1. https://github.com/NixOS/nixpkgs/pull/536043 was backported to `staging-26.05` and already landed on `release-26.05`

2. Because we targed staging-next we also remove the patch for unicode 17 that was fixed on  `unstable` with https://github.com/NixOS/nixpkgs/pull/520553 (not backportable), and on `release-26.05` through https://github.com/NixOS/nixpkgs/pull/525241
