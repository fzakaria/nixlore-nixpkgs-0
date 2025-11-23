From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: fix eval for native LLVM
Date: Sun, 23 Nov 2025 17:45:01 +0000
Message-ID: <463361.c3568188730@nixpkgs.nixlore.dev>
In-Reply-To: <463361@nixpkgs.nixlore.dev>
References: <463361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463361#issuecomment-3568188730
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, #463395 actually makes it possible. This PR just makes eval not broken. My idea is to have the native LLVM not cause any side effects so the eval fix is in its own PR.
