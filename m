From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fish: The 'command not found' error message is broken when using the fish shell
Date: Tue, 15 Jul 2025 23:41:39 +0000
Message-ID: <425613.c3076081921@nixpkgs.nixlore.dev>
In-Reply-To: <425613@nixpkgs.nixlore.dev>
References: <425613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/425613#issuecomment-3076081921
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is expected behavior if you’re using flakes for your system configuration, caused by ce0a4828723617b23f7fc2973a9b2e53a33904a5.

Setting `programs.command-not-found.enable` to false will get you back to the expected behavior, or you can explore the various ways to get the programs database in your configuration.
