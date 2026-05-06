From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.lupa: devendor lua and luajit
Date: Wed, 06 May 2026 06:46:12 +0000
Message-ID: <514916.c4385714206@nixpkgs.nixlore.dev>
In-Reply-To: <514916@nixpkgs.nixlore.dev>
References: <514916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514916#issuecomment-4385714206
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that this PR may have unintentionally broken support for aarch64 machines, as [luajit_2_0 does not support the aarch64 architecture](https://github.com/NixOS/nixpkgs/blob/0c88e1f2bdb93d5999019e99cb0e61e1fe2af4c5/pkgs/development/interpreters/luajit/2.0.nix#L22-L26)
