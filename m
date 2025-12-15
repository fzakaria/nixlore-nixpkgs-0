From: "schembriaiden" <schembriaiden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jellyfin-media-player: rename to jellyfin-desktop
Date: Mon, 15 Dec 2025 09:48:42 +0000
Message-ID: <470833.c3654727606@nixpkgs.nixlore.dev>
In-Reply-To: <470833@nixpkgs.nixlore.dev>
References: <470833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470833#issuecomment-3654727606
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made some changes, but I think this should not be merged. The Darwin builds, but does not run on Mac as it crashes on launch, I think its a similar issues to this:

https://github.com/NixOS/nixpkgs/pull/465340#issuecomment-3588721057

I have also noticed that version 2.0.0 has been changed to a Pre-Release on the release page, so for now I will change this to a draft PR because I think the issue is upstream. If anyone wants to do a review of the new changes feel free :)

Maybe we could watch this issue too: https://github.com/jellyfin/jellyfin-desktop/issues/1027
