From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: Use runtime instruction dispatch for massive speedups
Date: Fri, 08 May 2026 23:10:43 +0000
Message-ID: <518204.c4410507657@nixpkgs.nixlore.dev>
In-Reply-To: <518204@nixpkgs.nixlore.dev>
References: <518204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518204#issuecomment-4410507657
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This increases the size of the package: 26 -> 41 MB for the additional specialised code.

Totally acceptable for the > 10x speedup and less need for users to make custom builds for their hardware (thus also having to no longer rebuild all nix packages that depend on `llama-cpp`).
