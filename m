From: "Gskartwii" <Gskartwii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minimal-bootstrap.tinycc-{mes,musl*}: Fix broken fetches
Date: Wed, 21 Oct 2026 08:22:26 +0000
Message-ID: <576526.c6311459989@nixpkgs.nixlore.dev>
In-Reply-To: <576526@nixpkgs.nixlore.dev>
References: <576526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576526#issuecomment-6311459989
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The gcc patch is not blocked by Anubis, it's a hash mismatch.

Right, my bad. That considered, tinycc failures might also be a geoblock rather than Anubis. With the proper fix for GCC in #576623, I'll trim this down to just the tinycc mirror change.
