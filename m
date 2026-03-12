From: "devurandom" <devurandom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lemonade-ai: init at 10.8.1, nixos/lemonade-ai: init
Date: Thu, 12 Mar 2026 23:52:01 +0000
Message-ID: <498314.c4051157509@nixpkgs.nixlore.dev>
In-Reply-To: <498314@nixpkgs.nixlore.dev>
References: <498314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498314#issuecomment-4051157509
X-GitHub-Login: devurandom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm probably still missing things because I still have a `NPU hardware: No` when I run `lemonade-router` in version 10, on AMD Ryzen AI 9 HX 370 w/ Radeon 890M.

Note that Lemonade appears to cache hardware information, cf. https://github.com/lemonade-sdk/lemonade/issues/5#issuecomment-4050979919 -- you'll have to wipe the cache manually after xrt and xdna are installed.

Sometimes comparing build scripts with other distributions can help.  Instructions for Fedora 43 can be found at https://github.com/lemonade-sdk/lemonade/issues/1315.
