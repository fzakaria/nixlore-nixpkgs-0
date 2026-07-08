From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meshlab: fix launch failure with EGL-only glew
Date: Wed, 08 Jul 2026 16:02:37 +0000
Message-ID: <539294.c4916743333@nixpkgs.nixlore.dev>
In-Reply-To: <539294@nixpkgs.nixlore.dev>
References: <539294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539294#issuecomment-4916743333
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In any case I have tested now that this change indeed makes Meshlab start again, so I'll merge it since it's a straight improvement over it not starting at all.

Linking here the other packages that do it this way:

* bc2d23018611a20e9af5ef97889095869e9ac5ec openscad: override glew to disable EGL fixing build failure (#530580)
* 64362435546190aecbd584a96038b3f4477886e9 rpcs3: override glew to disable EGL fixing build failure (#530692)
