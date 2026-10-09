From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treefmt.withConfig: use `runCommand` in place of `runCommandLocal` in `check` drv
Date: Fri, 09 Oct 2026 13:24:10 +0000
Message-ID: <567337.c6081787374@nixpkgs.nixlore.dev>
In-Reply-To: <567337@nixpkgs.nixlore.dev>
References: <567337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567337#issuecomment-6081787374
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello all,

I wrote about this in my blog: https://not-a-number.io/2026/nixcon-2026/

After giving a second thought, I think this PR should be closed. Replacing `runCommandLocal` with `runCommand` is not going to fix the issue I had.

Choice is yours.

Thanks!
