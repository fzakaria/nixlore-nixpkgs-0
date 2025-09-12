From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode: 1.103.2 -> 1.104.0, vscodium: 1.103.25610 -> 1.104.06114
Date: Fri, 12 Sep 2025 17:54:15 +0000
Message-ID: <442201.c3286330270@nixpkgs.nixlore.dev>
In-Reply-To: <442201@nixpkgs.nixlore.dev>
References: <442201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442201#issuecomment-3286330270
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The vscode-remote-ssh test is failing [since its introduction](https://github.com/NixOS/nixpkgs/pull/243500#issuecomment-1636642197). For basic functionality the vscodium test is probably more useful (I expect the vscodium.xorg test to pass on x86_64 and aarch64 and vscodium.wayland test to pass [on x86_64](https://github.com/NixOS/nixpkgs/issues/207234))

I opened https://github.com/NixOS/nixpkgs/pull/442430 to drop this test.
