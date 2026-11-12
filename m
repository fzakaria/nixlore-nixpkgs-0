From: "Boosted-Bonobo" <Boosted-Bonobo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtorrent-rasterbar-2_1_x: build dependencies with a newer C standard
Date: Thu, 12 Nov 2026 21:50:14 +0000
Message-ID: <587301.c6836889862@nixpkgs.nixlore.dev>
In-Reply-To: <587301@nixpkgs.nixlore.dev>
References: <587301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587301#issuecomment-6836889862
X-GitHub-Login: Boosted-Bonobo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No particular reason for choosing postUnpack over postPatch.

Taking from the phases list, postUnpack is the first one where the code is available.
