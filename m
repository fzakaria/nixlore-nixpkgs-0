From: "fugidev" <fugidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: joplin-desktop: Backup plugin (built-in) uses non Nix version of 7za
Date: Fri, 16 Jan 2026 21:18:01 +0000
Message-ID: <477491.c3761844679@nixpkgs.nixlore.dev>
In-Reply-To: <477491@nixpkgs.nixlore.dev>
References: <477491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/477491#issuecomment-3761844679
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried replacing this 7za binary with a symlink to the one from `pkgs.p7zip` (see linked commit above). But this seems to break the backup plugin (as in, it doesn't load at all).

That being said, I can't reproduce the failure to create a backup either. It seems to work fine in my testing.
