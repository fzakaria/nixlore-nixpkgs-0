From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moltenvk: 1.2.11 -> 1.3.0
Date: Thu, 28 Aug 2025 13:02:37 +0000
Message-ID: <434130.c3233417292@nixpkgs.nixlore.dev>
In-Reply-To: <434130@nixpkgs.nixlore.dev>
References: <434130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434130#issuecomment-3233417292
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the overlay version of this I'm using, if anyone else wants to get their `llama-cpp-vulkan` working on macOS without waiting for a `staging` merge. It can either replace `moltenvk` globally, resulting in lots of rebuilds, or just for specific packages like `llama-cpp`. It's not the most efficient Nix code - it has to eval another Nixpkgs with another overlay added to extract its version of `llama-cpp` - but it works, and automatically starts using the Nixpkgs version again once it's newer than the version in the overlay.

https://gist.github.com/Rhys-T/39b13de4dbdf5573a67a3d4bc898c2eb
