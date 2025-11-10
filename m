From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level/release-cuda: add gpuChecks behind a default-off parameter
Date: Mon, 10 Nov 2025 10:20:20 +0000
Message-ID: <454251.c3510675549@nixpkgs.nixlore.dev>
In-Reply-To: <454251@nixpkgs.nixlore.dev>
References: <454251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454251#issuecomment-3510675549
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's upstream your ci/eval IFD jobset here, behind another include/enable flag.
We keep an essential hard-coded package list, hard-coded essential gpuChecks, the optional IFD extension, and then we add `recurseIntoAttrs`-based auto-detected `gpuChecks` (maybe in a separate PR)
