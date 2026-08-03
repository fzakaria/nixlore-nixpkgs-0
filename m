From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] boringssl: 0.20260526.0 -> 0.20260803.0
Date: Mon, 03 Aug 2026 10:44:50 +0000
Message-ID: <548746.c5165344383@nixpkgs.nixlore.dev>
In-Reply-To: <548746@nixpkgs.nixlore.dev>
References: <548746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548746#issuecomment-5165344383
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

trusttunnel seems to depend on secp224r1, cc @K900 

Edit: they just depend on a pretty old version of the boring-sys crate (4.19, current are 4.22 and 5.1), mhm

Edit 2: Looks like recent versions of boringssl are only supported by the boring crate in version 5 and newer, v4 is pinned to a three years old version of boringssl upstream. Waiting on maintainer feedback (K900) on whether to keep the compatibility patch or to look into getting trusttunnel to boring v5.
