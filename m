From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode-runner: SQLite3 required
Date: Tue, 02 Sep 2025 19:29:10 +0000
Message-ID: <439662.c3246537695@nixpkgs.nixlore.dev>
In-Reply-To: <439662@nixpkgs.nixlore.dev>
References: <439662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439662#issuecomment-3246537695
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

It's weird, i don't have this behavior

Does it works inside KRunner ?

To check, do this :

1. Open a folder inside VSCode
2. Close VSCode
3. Open KRunner
4. Type the name of the folder
5. `Enter` should open the folder inside VSCode

What are the logs of KRunner or VSCode-runner ?

```sh
journalctl --boot | grep 'krunner|vscode.runner'
```
