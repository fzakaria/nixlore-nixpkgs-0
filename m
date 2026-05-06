From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] [Backport release-25.11] plover: fix crashes, move to python3Packages, and expose under pkgs/by-name
Date: Wed, 06 May 2026 21:39:38 +0000
Message-ID: <514463.c4392384672@nixpkgs.nixlore.dev>
In-Reply-To: <514463@nixpkgs.nixlore.dev>
References: <514463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514463#issuecomment-4392384672
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased this feature branch to utilise the now-landed `python3Packages.buildPythonPackage (finalAttrs: { })` backport PR #476950
- #476950
