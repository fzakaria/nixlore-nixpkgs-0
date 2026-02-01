From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift: mark linux as broken
Date: Sun, 01 Feb 2026 07:43:59 +0000
Message-ID: <484305.c3830543881@nixpkgs.nixlore.dev>
In-Reply-To: <484305@nixpkgs.nixlore.dev>
References: <484305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484305#issuecomment-3830543881
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like we have a Darwin fix.

Only on aarch64, still seems to be broken on x86_64.

https://hydra.nixos.org/job/nixpkgs/unstable/swiftPackages.swift-unwrapped.x86_64-darwin
