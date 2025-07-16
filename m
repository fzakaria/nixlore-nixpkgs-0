From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zulu24: 24.0.1 -> 24.0.2
Date: Wed, 16 Jul 2025 15:08:37 +0000
Message-ID: <425621.c3079065680@nixpkgs.nixlore.dev>
In-Reply-To: <425621@nixpkgs.nixlore.dev>
References: <425621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425621#issuecomment-3079065680
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, my machine is not going to build `openjdk24` under the new zulu because, well, I'm not on darwin... 

This PR updates Zulu on all 4 major platforms (darwin and linux, x86 and aarch 64.)  The un-updated hashes are the ones for the builds with JavaFX included. Is there something I'm missing?

**Update:** I think you may be referring to something you mentioned in another thread: that Zulu is used to bootstrap OpenJDK on Darwin. I do hope we can eventually get some automated tests that can really kick the tires of a configurable JDK.
