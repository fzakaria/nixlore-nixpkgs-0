From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.torchtune: skip failing tests on x86_64-linux
Date: Sun, 25 Jan 2026 00:35:03 +0000
Message-ID: <482990.c3795758884@nixpkgs.nixlore.dev>
In-Reply-To: <482990@nixpkgs.nixlore.dev>
References: <482990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482990#issuecomment-3795758884
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So this is caused by aotinductor (from torch) creating so with executable stack, is it possible to fix the root cause?

That would be great indeed. For now, I have absolutely no idea what would be the underlying cause.
I heavily suspect this being a regression brought by https://github.com/NixOS/nixpkgs/pull/479279.

If anyone has an idea, please feel free to chime in :)
