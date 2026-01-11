From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreboot-toolchain: 25.09 -> 25.12
Date: Sun, 11 Jan 2026 01:59:58 +0000
Message-ID: <472840.c3733822927@nixpkgs.nixlore.dev>
In-Reply-To: <472840@nixpkgs.nixlore.dev>
References: <472840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472840#issuecomment-3733822927
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How did the checks pass? allowedRequisites has been problematic on my machine

I think this may have started failing recently, potentially related to recent fetchgit changes? Regardless, I don't think we need `allowedRequisites`, fix is [here](https://github.com/NixOS/nixpkgs/pull/478900).
