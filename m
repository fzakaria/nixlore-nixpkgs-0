From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] raygui: fix raygui.pc Cflags
Date: Sun, 08 Mar 2026 23:18:09 +0000
Message-ID: <497949.r3912171248@nixpkgs.nixlore.dev>
In-Reply-To: <497949@nixpkgs.nixlore.dev>
References: <497949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497949#pullrequestreview-3912171248
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Oh yeah `pkg-config --cflags raygui` has `-I\{includedir\}` while `pkg-config --variable=includedir raygui` was good

Reviewed-by: Sigmanificient <Sigmanificient@users.noreply.github.com>
