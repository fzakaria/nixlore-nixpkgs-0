From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swift: mark linux as broken
Date: Sun, 01 Feb 2026 11:38:02 +0000
Message-ID: <484305.c3830925103@nixpkgs.nixlore.dev>
In-Reply-To: <484305@nixpkgs.nixlore.dev>
References: <484305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484305#issuecomment-3830925103
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Looks like we have a Darwin fix. This PR would still be useful to mark Swift as broken on Linux

Just want to mention the linux fix here: https://github.com/NixOS/nixpkgs/pull/485380

I will for now mark it broken for linux and x86_64-darwin so those prs can mark it unbroken when fixed.


> Only on aarch64, still seems to be broken on x86_64.
> 
> [hydra.nixos.org/job/nixpkgs/unstable/swiftPackages.swift-unwrapped.x86_64-darwin](https://hydra.nixos.org/job/nixpkgs/unstable/swiftPackages.swift-unwrapped.x86_64-darwin)

If you can reproduce the issue, please open up another issue linking to the darwin being broken. I will mark it broken in this pr with an empty info.
