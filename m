From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cargo-bundle: unstable-2023-08-18 -> 0.9.0
Date: Thu, 27 Nov 2025 15:33:52 +0000
Message-ID: <465636.c3586474241@nixpkgs.nixlore.dev>
In-Reply-To: <465636@nixpkgs.nixlore.dev>
References: <465636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465636#issuecomment-3586474241
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Ah I see](https://github.com/burtonageo/cargo-bundle/blob/01ae2539d0d49384bc3f7d2d151dbda297f45abf/src/bundle/linux/appimage_bundle.rs#L48), that'll be `makeWrapper` combined with `--set PATH ${lib.makeBinPath squashfstools}`.
