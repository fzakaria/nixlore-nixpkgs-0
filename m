From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cling: 1.0 -> 1.2-unstable-2025-09-01
Date: Tue, 02 Sep 2025 23:24:55 +0000
Message-ID: <439740.c3247118642@nixpkgs.nixlore.dev>
In-Reply-To: <439740@nixpkgs.nixlore.dev>
References: <439740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439740#issuecomment-3247118642
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, yes, and something would need doing about `xeus-cling`… in particular in regards to the wrapper flags stuff. So it is possible that “keep the existing custom wrapper but switch to the Nixpkgs LLVM build” is the happy middle ground here. I’m happy with whatever gets rid of the old `llvmPackages_*` dependency, in the end; I just got carried away here trying to do some clean‐up.
