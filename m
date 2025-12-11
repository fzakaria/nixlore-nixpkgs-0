From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rstudio: fix hardcoded /usr/bin/which paths
Date: Thu, 11 Dec 2025 20:45:27 +0000
Message-ID: <469894.c3643716377@nixpkgs.nixlore.dev>
In-Reply-To: <469894@nixpkgs.nixlore.dev>
References: <469894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469894#issuecomment-3643716377
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Kupac @b-rodrigues do you know what might have happened that made it fail to launch now, but not before?

Interestingly, when I tried out older versions of the package by going back to earlier git revisions, it still failed to launch.
And I'm pretty sure it didn't use to do that.

Maybe somehow the failure is related to the current system config and not to the version of nixpkgs used to build the package...? And if yes, how?
