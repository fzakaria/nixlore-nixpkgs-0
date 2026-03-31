From: "sjagoe" <sjagoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/unifi: shutdown very slow due to mongodb
Date: Tue, 31 Mar 2026 22:21:44 +0000
Message-ID: <502333.c4165954985@nixpkgs.nixlore.dev>
In-Reply-To: <502333@nixpkgs.nixlore.dev>
References: <502333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/502333#issuecomment-4165954985
X-GitHub-Login: sjagoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see no change with `KillMode=control-group`

```
Mar 31 22:22:54 server systemd[1]: unifi.service: State 'final-sigterm' timed out. Killing.
Mar 31 22:22:54 server systemd[1]: unifi.service: Killing process 1535574 (mongod) with signal SIGKILL.
Mar 31 22:22:54 server systemd[1]: unifi.service: Failed with result 'timeout'.
Mar 31 22:22:54 server systemd[1]: Stopped UniFi controller daemon.
```
