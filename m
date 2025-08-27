From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] firefox-{beta,devedition}-unwrapped: 142.0b9 -> 143.0b2 (+ nss_latest: 3.114 -> 3.115, nss_3_114: init)
Date: Wed, 27 Aug 2025 01:58:11 +0000
Message-ID: <435623.c3226480958@nixpkgs.nixlore.dev>
In-Reply-To: <435623@nixpkgs.nixlore.dev>
References: <435623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435623#issuecomment-3226480958
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue with Darwin is that Firefox started using API that is only available in SDK 15.4 while we still ship 15.2 in nixpkgs. We can pull the API from sourceRelease for "xnu" though (it was there before 15.4; 15.4 only made it public). I will post a patch once I make it work. Thanks for bringing it up to my attention @jopejoe1
