From: "cshuaimin" <cshuaimin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/beszel: Non-existing Beszel Hub ExecStartPre command
Date: Tue, 07 Jul 2026 15:27:02 +0000
Message-ID: <512567.c4905472948@nixpkgs.nixlore.dev>
In-Reply-To: <512567@nixpkgs.nixlore.dev>
References: <512567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/512567#issuecomment-4905472948
X-GitHub-Login: cshuaimin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a `beszel-hub migrate history-sync` command:
```console
$ beszel-hub migrate --help
Supported arguments are:
- up            - runs all available migrations
- down [number] - reverts the last [number] applied migrations
- create name   - creates new blank migration template file
- collections   - creates new migration file with snapshot of the local collections configuration
- history-sync  - ensures that the _migrations history table doesn't have references to deleted migration files
```
