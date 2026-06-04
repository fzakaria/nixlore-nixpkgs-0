From: "mirkolenz" <mirkolenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: llama-cpp
Date: Thu, 04 Jun 2026 11:22:50 +0000
Message-ID: <527419.c4621672724@nixpkgs.nixlore.dev>
In-Reply-To: <527419@nixpkgs.nixlore.dev>
References: <527419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/527419#issuecomment-4621672724
X-GitHub-Login: mirkolenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yuannan Tried running `nix build github:ggml-org/llama.cpp/b9503 --no-write-lock-file` but had issues due to the use of the old apple sdk pattern. Investigated it a bit and there seems to be an upstream nodejs issue causing the build failure.
