From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] karabiner-{dk,elements}: update both
Date: Fri, 08 May 2026 18:00:42 +0000
Message-ID: <517113.c4408725705@nixpkgs.nixlore.dev>
In-Reply-To: <517113@nixpkgs.nixlore.dev>
References: <517113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517113#issuecomment-4408725705
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried this now, and while it seems to work, there seem to be a few rough edges:

- While the app shows version 16.0.0, the update checker still finds 16.0.0 as an "update"
- In Setup, I can't get past "Please enable background services", even though they are enabled, other components still say "Please configure Background Services first"
- After I restarted my macbook, I can't open "Settings" from the Karabiner menu icon any more, but opening it from spotlight search or directly from app still works

That said, all my previous key mappings continued to work. I tried a full uninstall from the UI, then uninstall via `environment.systemPackages`, then reinstall via `environment.systemPackages`, and the problem was not solved…

However maybe I messed up my state with previous brew-based installations. I ended up removing this version (with a heavy sigh), and adding it to the brew list of casks.
