From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim-unwrapped: 0.12.5 -> 0.12.6
Date: Sat, 10 Oct 2026 14:41:40 +0000
Message-ID: <572220.c6098659634@nixpkgs.nixlore.dev>
In-Reply-To: <572220@nixpkgs.nixlore.dev>
References: <572220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572220#issuecomment-6098659634
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

would rather add `writableTmpDirAsHomeHook` to the check inputs rather than hiding logs.

The failure in avante was fixed on avante's master (not sure if it's released), it's a flakyness bug  so retrying the build might succeed.
