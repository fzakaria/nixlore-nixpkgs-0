From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audiofile: add many CVE patches
Date: Wed, 13 Aug 2025 21:58:23 +0000
Message-ID: <433160.c3185966659@nixpkgs.nixlore.dev>
In-Reply-To: <433160@nixpkgs.nixlore.dev>
References: <433160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433160#issuecomment-3185966659
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given it's used (transitively) by packages like gst-plugins-bad, I don't think we'll be able to mark it as something which would cause builds to fail any time soon.

Additionally, given the number of rebuilds, make sure this targets staging.

I added the tag for it to be backported as well.
