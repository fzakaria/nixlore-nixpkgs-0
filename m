From: "agarmu" <agarmu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wrapFirefox: add wrapped executable in $out/bin on macOS
Date: Sun, 12 Jul 2026 13:12:48 +0000
Message-ID: <539466.c4951303561@nixpkgs.nixlore.dev>
In-Reply-To: <539466@nixpkgs.nixlore.dev>
References: <539466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539466#issuecomment-4951303561
X-GitHub-Login: agarmu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, Sorry for not clarifying this before. I am used to executing 'firefox' from the command line, and noticed that there are other nixpkgs derivations which add a wrapper to the executable in $out/bin on macOS, so I thought to make this contribution.

It also has potential use if one is trying to use a temporary shell on macOS, since to my knowledge it is somewhat annoying to locate things in Applications/ inside a nix-shell (or similar).

In case you think it is better to use Firefox, etc. using 'open Firefox.app' or similar, please feel free to close the PR (and sorry for having wasted your time).
