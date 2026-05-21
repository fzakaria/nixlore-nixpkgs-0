From: "zacharyweiss" <zacharyweiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/llama-cpp: Failed to create //.cache for shader cache (Read-only file system)---disabling.
Date: Thu, 21 May 2026 13:54:20 +0000
Message-ID: <441531.c4508950699@nixpkgs.nixlore.dev>
In-Reply-To: <441531@nixpkgs.nixlore.dev>
References: <441531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441531#issuecomment-4508950699
X-GitHub-Login: zacharyweiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

^ fully endorse, I think the cachedirectory naming shifted for the unit s.t. my original cachedirectory fix now conflicts with the upstream naming, and with matching naming, would be redundant to set downstream (`llama.cpp` vs `llama-cpp`)

Cf. https://github.com/NixOS/nixpkgs/commit/97b35f64203727331dc095664934070eef9e827d
