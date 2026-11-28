From: "ymstnt" <ymstnt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_fcast-receiver_2.2.1_=E2=86=92_3.0.4?=
Date: Sat, 28 Nov 2026 16:42:43 +0000
Message-ID: <594446.c7242452827@nixpkgs.nixlore.dev>
In-Reply-To: <594446@nixpkgs.nixlore.dev>
References: <594446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/594446#issuecomment-7242452827
X-GitHub-Login: ymstnt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've reviewed #594584. `2.2.4` seems to be the last version still using Electron, upstream switched to a Rust-based one from `3.0.1` which will require a complete rework of the package. 

I've tried to build my [own version here](https://github.com/ymstnt/nixpkgs/commit/2cac7870c6b509c7c839cd8778f5311d0afec6e0) with an LLM since I don't know enough Nix myself, but that is how far I've got. It seems like it requires a separate build of Opus and GStreamer, seems a lot more complicated than it probably needs to be.
