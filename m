From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password-gui: update-sources.py: use Sequoia instead of GnuPG
Date: Mon, 20 Oct 2025 17:05:26 +0000
Message-ID: <453639.c3422996312@nixpkgs.nixlore.dev>
In-Reply-To: <453639@nixpkgs.nixlore.dev>
References: <453639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453639#issuecomment-3422996312
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Does this affects #452203 in any way? Or just the bot updates?
> 
> I'd rather not merge #452203 to allow a first positive run with @r-ryantm. Especially given 8.11.14 update isn't time sensitive, [bringing translation changes and a minor UI annoyance](https://releases.1password.com/linux/stable/8.11.14/).
> 
> Mere version bumps to package that moves as often as 1Password shouldn't be a human maintainer task. I hope you actually used the maintainer scripts to create the patch, rather than manually downloading the release files, checking PGP signatures, generating NAR hashes and editing the JSON file.

Yes, I did use the scripts. I always wondered why the bot never updated it but I noticed human intervention was needed. I hope it will finally work again now, thank you for the great work!
