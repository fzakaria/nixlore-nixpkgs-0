From: "Phantomwise" <Phantomwise@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libation: fails to launch, no error messages
Date: Wed, 13 Aug 2025 11:47:32 +0000
Message-ID: <433269.c3183489496@nixpkgs.nixlore.dev>
In-Reply-To: <433269@nixpkgs.nixlore.dev>
References: <433269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/433269#issuecomment-3183489496
X-GitHub-Login: Phantomwise
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for checking out the issue!

> Btw you could see the error message in `~/Libation/*.log`

No logs ☹️ 

I wiped the whole folder when trying to troubleshoot earlier, in case the symlinks I had in it were causing the issue. It hasn't been recreated when trying to run libation from unstable, though libation from stable does ask to create a config dir on startup.

New tests:
- Creating `~/Libation/` manually --> the bugged version of libation doesn't write anything in it.
- Rebuilding with libation from stable, launching it, letting it create `~/Libation/` and whatever else it might need, then rebuilding with libation from unstable and launching it --> nothing new is written in the folder, so still no logs
