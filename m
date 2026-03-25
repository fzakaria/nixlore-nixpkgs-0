From: "chrjabs" <chrjabs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-sat: 1.8.dev30 -> 1.9.dev2
Date: Wed, 25 Mar 2026 19:42:35 +0000
Message-ID: <503454.c4129300041@nixpkgs.nixlore.dev>
In-Reply-To: <503454@nixpkgs.nixlore.dev>
References: <503454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503454#issuecomment-4129300041
X-GitHub-Login: chrjabs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test failure for `portmod` on `aarch64-linux` is probably because this was run on `x86_64-linux` in a VM. I'll rerun `nixpkgs-review` on a native `aarch64-linux` machine.
