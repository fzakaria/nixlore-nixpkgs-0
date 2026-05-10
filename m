From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libsidplayfp: 2.16.1 -> 3.0.2
Date: Sun, 10 May 2026 12:43:37 +0000
Message-ID: <517074.c4415313110@nixpkgs.nixlore.dev>
In-Reply-To: <517074@nixpkgs.nixlore.dev>
References: <517074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517074#issuecomment-4415313110
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> - moved residfp engine to an external library [(libresidfp)](https://github.com/libsidplayfp/libresidfp)

Seems to be the main cause of build failures of non-libsidplayfp projects. `sidplayfp` failure seems to be due to the new version cleaning up some things - I imagine this needs a bump to `sidplayfp` to 3.0.0 first (#516132).
