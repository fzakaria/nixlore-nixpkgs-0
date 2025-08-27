From: "Rhys-T" <Rhys-T@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moltenvk: 1.2.11 -> 1.3.0
Date: Wed, 27 Aug 2025 12:58:26 +0000
Message-ID: <434130.c3228109991@nixpkgs.nixlore.dev>
In-Reply-To: <434130@nixpkgs.nixlore.dev>
References: <434130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434130#issuecomment-3228109991
X-GitHub-Login: Rhys-T
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tried this (in overlay form) on my Intel iMac, and I can actually get reasonable output from llama.cpp when using the GPU now!

It looks like [1.4.0](https://github.com/KhronosGroup/MoltenVK/releases/tag/v1.4.0) has been released since this PR was created. Do we need to look at skipping straight to that?
