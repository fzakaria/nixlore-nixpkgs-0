From: "megapixel-code" <megapixel-code@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kitty: Requiring confirmation to leave fresh terminal
Date: Tue, 19 May 2026 14:56:57 +0000
Message-ID: <439385.c4489039634@nixpkgs.nixlore.dev>
In-Reply-To: <439385@nixpkgs.nixlore.dev>
References: <439385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439385#issuecomment-4489039634
X-GitHub-Login: megapixel-code
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Guys, that is not a kitty issue, is something in your config. Check what program is running in that kitty when the confirmation message comes out. Most probably you have a pending job.

zsh was the pending job. adding the line to my config fixed it.
