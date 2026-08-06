From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-base: build vorbis support with libvorbis instead of tremor
Date: Thu, 06 Aug 2026 13:35:38 +0000
Message-ID: <546827.c5205329267@nixpkgs.nixlore.dev>
In-Reply-To: <546827@nixpkgs.nixlore.dev>
References: <546827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546827#issuecomment-5205329267
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what i can see, the only two remaining users of `tremor` are haskell sdl2-mixer bindings, and cmus (optional, also uses vorbis instead of tremor by default).
