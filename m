From: "norpol" <norpol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/programs.kdeconnect: bluetooth configuration incomplete
Date: Tue, 13 Jan 2026 13:48:15 +0000
Message-ID: <479507.c3744434009@nixpkgs.nixlore.dev>
In-Reply-To: <479507@nixpkgs.nixlore.dev>
References: <479507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479507#issuecomment-3744434009
X-GitHub-Login: norpol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you mean just `loginctl`?

```
loginctl
SESSION  UID USER SEAT  LEADER CLASS   TTY   IDLE SINCE       
 2 1000 pl   seat0 2091   user    tty2  no   -
 3 1000 pl   -     3007   manager -     no   -                      
 6 1000 pl   -     193676 user    pts/0 no   -                
3 sessions listed.
```
