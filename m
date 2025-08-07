From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] zombietrackergps: move to by-name, cleanup
Date: Thu, 07 Aug 2025 01:54:58 +0000
Message-ID: <431086.c3162161054@nixpkgs.nixlore.dev>
In-Reply-To: <431086@nixpkgs.nixlore.dev>
References: <431086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431086#issuecomment-3162161054
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Diff lgtm, why is there a rebuild for linux tho?

not sure, `wrapQtAppsHook` is in nativeBuildInputs so that's not the problem. for reference it's failing to build on master and this pr.
