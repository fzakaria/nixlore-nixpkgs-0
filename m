From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/system/etc/overlay: `mode` results in `fifo` pipes instead of files
Date: Wed, 19 Nov 2025 11:28:44 +0000
Message-ID: <462972.c3552186568@nixpkgs.nixlore.dev>
In-Reply-To: <462972@nixpkgs.nixlore.dev>
References: <462972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/462972#issuecomment-3552186568
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could we simply add an `apply` function to the mode option to pad the string with a zero if it's missing?
