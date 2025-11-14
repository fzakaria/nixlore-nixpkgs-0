From: "linusg" <linusg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kiesel: init (try 2)
Date: Fri, 14 Nov 2025 23:07:37 +0000
Message-ID: <435324.c3534995675@nixpkgs.nixlore.dev>
In-Reply-To: <435324@nixpkgs.nixlore.dev>
References: <435324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435324#issuecomment-3534995675
X-GitHub-Login: linusg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that as of https://codeberg.org/kiesel-js/kiesel/commit/e799c15d3b7c14ce93572126e4d70a568f52ae78 only tagged releases are used for Rust dependencies and they're all fetched from crates.io, so this might no longer have to depend on #387337.

Additionally there's an aport now which can be used for packaging inspiration: https://gitlab.alpinelinux.org/alpine/aports/-/blob/master/testing/kiesel/APKBUILD
