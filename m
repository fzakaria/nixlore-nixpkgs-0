From: "volkland" <volkland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vector: 0.59.0 -> 0.60.0
Date: Sun, 25 Oct 2026 10:04:15 +0000
Message-ID: <576203.c6396279252@nixpkgs.nixlore.dev>
In-Reply-To: <576203@nixpkgs.nixlore.dev>
References: <576203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576203#issuecomment-6396279252
X-GitHub-Login: volkland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe OOM?

Looks like that's the case. I wildly underestimated the resources needed to compile vector. I first tried with 4GiB total RAM in my build server, then 8GiB, then up to 16GiB which still did not work. In Hydra, the recent builds take between 45m to 2h to compile, so I'll try using the cache instead.

Hydra links:

* [vector.aarch64-darwin](https://hydra.nixos.org/build/350317616) 	
* [vector.aarch64-linux](https://hydra.nixos.org/build/350317618) 	
* [vector.x86_64-linux](https://hydra.nixos.org/build/350317617)
