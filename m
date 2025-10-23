From: "deejayem" <deejayem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] msgpack-tools: Fix build
Date: Thu, 23 Oct 2025 07:20:28 +0000
Message-ID: <454597.c3435499946@nixpkgs.nixlore.dev>
In-Reply-To: <454597@nixpkgs.nixlore.dev>
References: <454597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454597#issuecomment-3435499946
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * [Tracking: Build Failures with CMake 4 #445447](https://github.com/NixOS/nixpkgs/issues/445447)

Thank you, I hadn't seen that. It looks as though patching is preferred to using cmakeFlags, so I've changed that.

Upstream has moved away from cmake, but there hasn't been a release for a long time, so I'll raise a ticket about that later on.
