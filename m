From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 1.0.78 -> 1.0.104
Date: Sun, 23 Nov 2025 15:05:10 +0000
Message-ID: <460710.r3497813697@nixpkgs.nixlore.dev>
In-Reply-To: <460710@nixpkgs.nixlore.dev>
References: <460710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460710#pullrequestreview-3497813697
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I gave it a spin with
```console
$ nix run github:delafthi/nixpkgs/push-tqmpyxnlmpyk#opencode
```
I was (un)fortunate to discover Bun panicking from an illegal instruction once after quitting the TUI with ctrl+d, but I couldn't reproduce the crash.

I also glanced over the changes, shell style is mostly good although I prefer more "why" comments

Just saw that it was merged, haha, oh well. Nothing major, just some style nits that can be sorted out in the future.

Thanks for work getting this updated!
