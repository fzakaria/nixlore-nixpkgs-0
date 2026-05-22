From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mos: cannot start on login
Date: Fri, 22 May 2026 15:08:32 +0000
Message-ID: <515901.c4519894453@nixpkgs.nixlore.dev>
In-Reply-To: <515901@nixpkgs.nixlore.dev>
References: <515901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/515901#issuecomment-4519894453
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



> is visible in `launchctl`:
> 
> ```
> user@MacBookPro:~/ > launchctl print gui/$(id -u) | grep com.caldis.Mos
> 		     995      - 	application.com.caldis.Mos.32574853.32575041
> ```

Meaningless, I also have the same. That just means the application started, _not_ that it is correctly launched at login.

Remember that `launchd` is also PID 1, so this is just listing running processes.




> My guess is it could be due to missing permissions for the application startup?

What permissions? It runs fine when I launch it manually.
