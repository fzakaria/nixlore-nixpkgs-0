From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/console: start vconsole-setup service after local-fs.target
Date: Wed, 01 Jul 2026 13:20:20 +0000
Message-ID: <430883.c4855370825@nixpkgs.nixlore.dev>
In-Reply-To: <430883@nixpkgs.nixlore.dev>
References: <430883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430883#issuecomment-4855370825
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has been fixed for a while on my system.

No idea what fixed this. Perhaps switching to systemd initrd by default did the trick.

```
❯  systemctl status systemd-vconsole-setup.service           
● systemd-vconsole-setup.service - Virtual Console Setup
     Loaded: loaded (/etc/systemd/system/systemd-vconsole-setup.service; linked; preset: ig>
     Active: active (exited) since Wed 2026-07-01 18:01:15 IST; 47min ago
 Invocation: 19b9b0f651f644cf96e3b917cefed7f4
       Docs: man:systemd-vconsole-setup.service(8)
             man:vconsole.conf(5)
   Main PID: 1109 (code=exited, status=0/SUCCESS)
         IO: 99.3M read, 0B written
   Mem peak: 57.5M
        CPU: 93ms

Jul 01 18:01:14 Ainz-NIX systemd[1]: Starting Virtual Console Setup...
Jul 01 18:01:15 Ainz-NIX systemd[1]: Finished Virtual Console Setup.
```

As such this PR is no longer relevant.
