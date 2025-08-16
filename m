From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moltenvk: 1.2.11 -> 1.3.0
Date: Sat, 16 Aug 2025 03:21:18 +0000
Message-ID: <434130.c3193337521@nixpkgs.nixlore.dev>
In-Reply-To: <434130@nixpkgs.nixlore.dev>
References: <434130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434130#issuecomment-3193337521
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was tested in the following way:

- the package builds (for aarch64; I'm going to confirm for x86_64 later).
- I was able to run `podman` machine using `krunkit` linked to it through `libkrun-efi`.
- I was able to run `ramalama` llm on the podman machine with GPU acceleration, with reasonable results.
- I was able to run `ramalama` llms omitting podman (`--nocontainer`, running baremetal llama-cpp-vulkan) and get reasonable results from them.
