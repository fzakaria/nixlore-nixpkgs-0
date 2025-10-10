From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.hipblaslt: stop inlining war and peace in asm comments
Date: Fri, 10 Oct 2025 19:59:12 +0000
Message-ID: <449985.c3392147751@nixpkgs.nixlore.dev>
In-Reply-To: <449985@nixpkgs.nixlore.dev>
References: <449985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449985#issuecomment-3392147751
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It still needs way too much space with the patch, but it reduces it enough that it should pass on hydra. Talked with @mweinelt

The current tmpfs on x86 _64-linux is still 160 GB. I still need to reinstall the builders to make that larger. We might get lucky until then.
