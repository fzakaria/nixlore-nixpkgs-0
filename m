From: "tobim" <tobim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ccls
Date: Wed, 08 Oct 2025 04:09:12 +0000
Message-ID: <449588.c3379494339@nixpkgs.nixlore.dev>
In-Reply-To: <449588@nixpkgs.nixlore.dev>
References: <449588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449588#issuecomment-3379494339
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest released version of ccls is not compatible with clang >= 20. The patch to add support is https://github.com/MaskRay/ccls/commit/4331c8958698d42933bf4e132f8a7d61f3cedb8c.

@DADA30000 can you try if overriding the `src` to the latest commit on master builds without overriding the llvm version and test whether that lsp works?
