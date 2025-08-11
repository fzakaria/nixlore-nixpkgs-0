From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitbutler: 0.14.19 -> 0.15.10
Date: Mon, 11 Aug 2025 16:25:24 +0000
Message-ID: <431873.c3175765550@nixpkgs.nixlore.dev>
In-Reply-To: <431873@nixpkgs.nixlore.dev>
References: <431873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431873#issuecomment-3175765550
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm guessing it patches Cargo.toml and then replaces half of Cargo.lock, but in this case I'd rather see cp ${./Cargo.lock} Cargo.lock in postPatch or something

That'd force us into vendoring a file 3x the size of the current patch at ~12k lines, which I don't think is a great idea either

An alternative could be to separate the Cargo.toml and Cargo.lock patch files? But honestly I've seen and done this many times without issue :shrug:
