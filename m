From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gl2ps: fix build with cmake v4
Date: Fri, 26 Sep 2025 20:46:41 +0000
Message-ID: <446287.r3273913811@nixpkgs.nixlore.dev>
In-Reply-To: <446287@nixpkgs.nixlore.dev>
References: <446287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446287#pullrequestreview-3273913811
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems fine with me. I don't think anything is currently attempting to build it with cmake 4 though (`nativeBuildInputs` in `master` is showing `cmake-3.31.7`), so I can't really comment on that.

Doesn't seem to break any of the current builds though.
