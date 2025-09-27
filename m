From: "cawilliamson" <cawilliamson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] browseros: init at 0.25.0
Date: Sat, 27 Sep 2025 14:02:40 +0000
Message-ID: <445986.c3341747083@nixpkgs.nixlore.dev>
In-Reply-To: <445986@nixpkgs.nixlore.dev>
References: <445986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445986#issuecomment-3341747083
X-GitHub-Login: cawilliamson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The browser is a security-critical software that needs to be built from source code and updated with the Chromium version in a timely manner. This package does not meet these conditions

How do we handle proprietary software in that case? I would argue that something like VMware Workstation which literally loads kernel modules is far more security critical but we don't build that from source code?

I can seek out a way to build this because the browser IS actually open source and I believe is essentially a patchset on top of Chromium *but* building it from potentially different source code versions than the developer intended seems like it has the potential to create massive problems.

If the package is actually being rejected - perhaps it would be advisable for me to submit it to somewhere like NUR?
