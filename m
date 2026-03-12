From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hicolor-icon-theme: add patch to support 1024x1024 resolution
Date: Thu, 12 Mar 2026 19:18:18 +0000
Message-ID: <497432.c4049384872@nixpkgs.nixlore.dev>
In-Reply-To: <497432@nixpkgs.nixlore.dev>
References: <497432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497432#issuecomment-4049384872
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there's a couple cases of absolutely giant icons that _could_ suggest also wanting to add the next multiple (ie. 2048) as well, but that feels kind of excessive to me. idk what other people's thoughts are

#491528 is one case we already have, as well as mangayomi and krunker. I tend to think we should just downscale to 1024 for the ridiculously huge ones because those are already massive resolutions (2048px is basically the entire height of a 4k screen!!!)
