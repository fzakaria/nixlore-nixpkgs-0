From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-compose: fix version reporting
Date: Sat, 20 Dec 2025 11:54:31 +0000
Message-ID: <472525.c3677763285@nixpkgs.nixlore.dev>
In-Reply-To: <472525@nixpkgs.nixlore.dev>
References: <472525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472525#issuecomment-3677763285
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added the `versionCheckHook` and veriefied its working correctly by temporarily reverting the `ldflags` change.

`docker_25` fails on `master` as well on `x86_64-linux`, and I do not have the capacity to check `*-darwin` or `aarch64-*` systems.
