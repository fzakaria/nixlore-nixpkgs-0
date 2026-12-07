From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensplat: 1.1.5 -> 1.2.2
Date: Mon, 07 Dec 2026 22:52:35 +0000
Message-ID: <594367.r6231039825@nixpkgs.nixlore.dev>
In-Reply-To: <594367@nixpkgs.nixlore.dev>
References: <594367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594367#pullrequestreview-6231039825
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Builds and runs with CUDA. Upstream 1.2.0 vendors nlohmann_json, nanoflann, cxxopts, glm, zlib and zstd, so those inputs and the FETCHCONTENT flag are now dead. I'll remove them in a follow-up PR.

Reviewed-by: 81reap <81reap@users.noreply.github.com>
