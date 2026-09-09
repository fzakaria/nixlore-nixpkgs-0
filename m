From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Open5GS nghttp2-server.c ogs_pool_id_calloc denial of service
Date: Wed, 09 Sep 2026 22:01:32 +0000
Message-ID: <526337.c5609342967@nixpkgs.nixlore.dev>
In-Reply-To: <526337@nixpkgs.nixlore.dev>
References: <526337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526337#issuecomment-5609342967
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the upstream report open5gs/open5gs#4474 was fixed in the Release-19 rewrite in v2.8.0 (the on_begin_headers handler now handles a missing stream gracefully instead of asserting), and both nixos-unstable and nixos-26.05 are on 2.8.0 now, so closing this. reopen if i've missed something
