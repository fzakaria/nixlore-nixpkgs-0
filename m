From: "kpbaks" <kpbaks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tracey: init at 1.4.0
Date: Sun, 30 Aug 2026 19:06:43 +0000
Message-ID: <537897.c5470674326@nixpkgs.nixlore.dev>
In-Reply-To: <537897@nixpkgs.nixlore.dev>
References: <537897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537897#issuecomment-5470674326
X-GitHub-Login: kpbaks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The program has a [flag to emit shell completion scripts for bash,zsh and fish](https://tracey.bearcove.eu/guide/cli-reference/#shell-completions). These can be installed as part of the package using [`installShellCompletion`](https://ryantm.github.io/nixpkgs/hooks/installShellFiles/#installshellfiles-installshellcompletion)
