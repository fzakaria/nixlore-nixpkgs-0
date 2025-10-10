From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sdrangel: fix build
Date: Fri, 10 Oct 2025 16:33:22 +0000
Message-ID: <449871.c3391088383@nixpkgs.nixlore.dev>
In-Reply-To: <449871@nixpkgs.nixlore.dev>
References: <449871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449871#issuecomment-3391088383
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`sdrpp` is already failing on `master` without my changes, see #445447
I haven't tried but probably simply bumping it is enough, there is already an open PR for that: https://github.com/NixOS/nixpkgs/pull/420930

I've tried running `nixpkgs-review` also for `aarch64-linux` but I ran out of memory :(
