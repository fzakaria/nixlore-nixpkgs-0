From: "crasm" <crasm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing Documentation: nixos/systemd/user requires linger enabled
Date: Wed, 10 Dec 2025 06:38:20 +0000
Message-ID: <469258.c3635618708@nixpkgs.nixlore.dev>
In-Reply-To: <469258@nixpkgs.nixlore.dev>
References: <469258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469258#issuecomment-3635618708
X-GitHub-Login: crasm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My specific issue is that “linger” specifically means allowing user processes to continue after ending the session, but lingering is apparently mandatory for `systemd.user.tmpfiles` or even `systemd.user.service` to be functional when no desktop environment is configured.

I can add the more extraneous details to the wiki, but a note in the man page about the connection between `users.users.<name>.linger` and systemd user services would be appropriate.
