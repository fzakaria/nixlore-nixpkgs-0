From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nixos-rebuild: Something keeps setting PermitRootLogin to "no" when building image for DO
Date: Tue, 03 Feb 2026 03:51:34 +0000
Message-ID: <486460.c3838894102@nixpkgs.nixlore.dev>
In-Reply-To: <486460@nixpkgs.nixlore.dev>
References: <486460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486460#issuecomment-3838894102
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can trace definitions of PermitRootLogin by loading your config in a repl and checking the `options` set, or using `nixos-option`. It should tell you which files are setting that option, and you may be able to find which file overrides the option.
