From: "Noratrieb" <Noratrieb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/speechd: fails to start with no config file found
Date: Mon, 05 Jan 2026 18:11:26 +0000
Message-ID: <477219.c3711564160@nixpkgs.nixlore.dev>
In-Reply-To: <477219@nixpkgs.nixlore.dev>
References: <477219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477219#issuecomment-3711564160
X-GitHub-Login: Noratrieb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some repl exploration and it looks like your PR is actually *not* at fault, as it hasn't arrived on my system yet. `options.services.speechd` only contains enable and package. Sorry for jumping to the conclusion too quickly. Your PR is not in unstable yet.
