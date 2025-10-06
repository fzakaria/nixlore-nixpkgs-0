From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.sebaubuntu-libs: init at 1.5.0-unstable-2025-07-25
Date: Mon, 06 Oct 2025 18:35:23 +0000
Message-ID: <433029.c3373300950@nixpkgs.nixlore.dev>
In-Reply-To: <433029@nixpkgs.nixlore.dev>
References: <433029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433029#issuecomment-3373300950
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Most binaries in that repository are statically compiled and open source. I haven't checked them all since there are quite a few but you're right about that part. Marking the packages as unfree should be fine though I think?

Yes simply marking AIK as unfree should be fine. Also you can set `android-image-kitchen.meta.sourceProvenance` to reflect that this package is built from native binaries.
