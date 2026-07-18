From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: watchexec (aarch64-darwin)
Date: Sat, 18 Jul 2026 18:38:57 +0000
Message-ID: <543288.c5012456994@nixpkgs.nixlore.dev>
In-Reply-To: <543288@nixpkgs.nixlore.dev>
References: <543288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/543288#issuecomment-5012456994
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems like the issue fixed by https://github.com/NixOS/nixpkgs/pull/536365. it may be some days until that reaches nixpkgs-unstable, and you're welcome to do what emilazy mentioned in the comments there wrt working around it for now and sending a revert to staging-next.
