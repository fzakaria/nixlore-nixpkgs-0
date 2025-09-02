From: "fmbearmf" <fmbearmf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode-runner: SQLite3 required
Date: Tue, 02 Sep 2025 23:50:57 +0000
Message-ID: <439662.c3247168915@nixpkgs.nixlore.dev>
In-Reply-To: <439662@nixpkgs.nixlore.dev>
References: <439662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439662#issuecomment-3247168915
X-GitHub-Login: fmbearmf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hello,
> 
> It's weird, i don't have this behavior
> 
> Does it works inside KRunner ?
> 
> To check, do this :
> 
> 1. Open a folder inside VSCode
> 2. Close VSCode
> 3. Open KRunner
> 4. Type the name of the folder
> 5. `Enter` should open the folder inside VSCode
> 
> What are the logs of KRunner or VSCode-runner ?
> 
> journalctl --boot | grep 'krunner|vscode.runner'

you can't reproduce? are you sure you're triggering getRecentWorkspacePaths?

https://github.com/Merrit/vscode-runner/blob/63a06b555e31246a7e390af6165e5abe9b79dc83/lib/database.dart#L97
