From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-copilot-cli: broken keychain support
Date: Thu, 07 May 2026 12:45:35 +0000
Message-ID: <516899.c4397209610@nixpkgs.nixlore.dev>
In-Reply-To: <516899@nixpkgs.nixlore.dev>
References: <516899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/516899#issuecomment-4397209610
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> However, when I tried to also trace the syscalls in its child processes

@sigasigasiga Yes, it is genreally recommended to pass `strace -f` to trace into child processes automatically.

> it indeed found `libsecret` but the error is still there nonetheless

Then I don't have a good next tip; might be good to ask an LLM to check in the source code (and perhaps its dependencies) where and how the secret storage is done; I often get the results that way within a few minutes.
