From: "agarmu" <agarmu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgphoto2: fix build on macOS
Date: Mon, 10 Aug 2026 05:00:17 +0000
Message-ID: <548463.c5236068692@nixpkgs.nixlore.dev>
In-Reply-To: <548463@nixpkgs.nixlore.dev>
References: <548463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548463#issuecomment-5236068692
X-GitHub-Login: agarmu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wegank i'm a little bit unsure if gating `gettext` behind `darwin` is sound; my understanding is that gettext is a dependency on both Linux and macOS, it's just that for some reason having `gettext` as a nativeBuildInput rather than a buildInput doesn't cause things to break horribly on Linux.
