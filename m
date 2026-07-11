From: "connor-grady" <connor-grady@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/bazarr: add settings option
Date: Sat, 11 Jul 2026 18:55:49 +0000
Message-ID: <519655.c4948372960@nixpkgs.nixlore.dev>
In-Reply-To: <519655@nixpkgs.nixlore.dev>
References: <519655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519655#issuecomment-4948372960
X-GitHub-Login: connor-grady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good point. I went ahead with using `lib.cli.toCommandLineShellGnu` for both args instead. It means smaller diffs in the future for adding/removing cli flags, and it handles escaping automatically so no one has to remember to write it again. Let me know if you dislike it though.
