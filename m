From: "cybardev" <cybardev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pyrefly: broken on >4K pagesize systems
Date: Thu, 09 Oct 2025 15:02:11 +0000
Message-ID: <450180.c3386218786@nixpkgs.nixlore.dev>
In-Reply-To: <450180@nixpkgs.nixlore.dev>
References: <450180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450180#issuecomment-3386218786
X-GitHub-Login: cybardev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a bit tricky to debug for us, since I don't use Asahi and could not reproduce on a `Linux debian 5.10.0-18-arm64 #1 SMP Debian 5.10.140-1 (2022-09-02) aarch64 GNU/Linux` VM. I think @QuiNzX uses NixOS on x86.

~~Do you think you could try the `yazi` approach and make a PR if that works?~~
Someone made a PR below. Do you think you can test (and maybe run `nixpkgs-review` on) the PR?
