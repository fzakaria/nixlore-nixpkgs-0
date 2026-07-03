From: "idoc1923" <idoc1923@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nextcloud: Nextcloud home directory not automatically created, when specified non-default `home` directory,
Date: Fri, 03 Jul 2026 12:49:36 +0000
Message-ID: <538078.c4876478108@nixpkgs.nixlore.dev>
In-Reply-To: <538078@nixpkgs.nixlore.dev>
References: <538078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/538078#issuecomment-4876478108
X-GitHub-Login: idoc1923
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry I wasn't clear. I thought it was obvious that *whatever tool* `nextcloud` uses internally to check and create directories would do the checking for the target directory, and
1. crash loudly if any parent directories don't exist
2. quietly create the target directory declaratively, if all its' parent directories exist.

Doesn't the `nextcloud` module do this automatically anyway, for `/var/lib/nextcloud`? Even if you delete the `nextcloud` folder from that, it'll just regenerate it. That's the behaviour I was expecting, but for all directories.
