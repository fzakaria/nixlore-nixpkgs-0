From: "Plamper" <Plamper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/services.desktopManager.plasma6: Polkit rule for lockscreen fingerprint not correct
Date: Fri, 08 May 2026 09:44:44 +0000
Message-ID: <517804.c4405420766@nixpkgs.nixlore.dev>
In-Reply-To: <517804@nixpkgs.nixlore.dev>
References: <517804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/517804#issuecomment-4405420766
X-GitHub-Login: Plamper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

logind log seems normal to me:

```
May 08 11:05:59 notebook systemd[1]: Started User Login Management.
May 08 11:06:01 notebook systemd-logind[1527]: New session 'c1' of user 'plasmalogin' with class 'greeter' and type 'wayland'.
May 08 11:06:01 notebook systemd-logind[1527]: New session '1' of user 'plasmalogin' with class 'manager-early' and type 'unspecified'.
May 08 11:06:20 notebook systemd-logind[1527]: New session '2' of user 'felix' with class 'user' and type 'wayland'.
May 08 11:06:20 notebook systemd-logind[1527]: New session '3' of user 'felix' with class 'manager' and type 'unspecified'.
May 08 11:06:25 notebook systemd-logind[1527]: Session c1 logged out. Waiting for processes to exit.
May 08 11:06:25 notebook systemd-logind[1527]: Removed session c1.
May 08 11:06:35 notebook systemd-logind[1527]: Removed session 1.
May 08 11:33:01 notebook systemd-logind[1527]: The system will suspend now!
May 08 11:40:12 notebook systemd-logind[1527]: Operation 'suspend' finished.
```
