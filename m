From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] navidrome: Use tinygo + wasm & zip shrinking to reduce output size
Date: Wed, 28 Oct 2026 02:22:45 +0000
Message-ID: <529095.c6458926035@nixpkgs.nixlore.dev>
In-Reply-To: <529095@nixpkgs.nixlore.dev>
References: <529095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529095#issuecomment-6458926035
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately I do not see this happening at this point in time. A possible way forward for reducing wasm binary sizes is including `wasm-opt` in the closure, but it explodes build times. I'm unsure of the benefit since it's just a few hundred KiB.
