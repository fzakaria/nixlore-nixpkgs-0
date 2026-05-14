From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libva1,libva1-minimal: drop
Date: Thu, 14 May 2026 09:32:42 +0000
Message-ID: <519971.r4288828204@nixpkgs.nixlore.dev>
In-Reply-To: <519971@nixpkgs.nixlore.dev>
References: <519971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519971#pullrequestreview-4288828204
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agree with the drop in principle, but libva1-minimal currently isn't broken, so wouldn't this technically be a breaking change?

https://hydra.nixos.org/job/nixpkgs/unstable/libva1-minimal.aarch64-linux
https://hydra.nixos.org/job/nixpkgs/unstable/libva1-minimal.x86_64-linux

(Asking because breaking changes are currently restricted on `master` according to the [release schedule](https://github.com/NixOS/nixpkgs/issues/503391).)
