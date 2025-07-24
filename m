From: "rajil" <rajil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: yubioath-flutter : (not working) ModuleNotFoundError: No module named 'smartcard.pcsc.PCSCContext'
Date: Thu, 24 Jul 2025 01:19:14 +0000
Message-ID: <427416.c3111637621@nixpkgs.nixlore.dev>
In-Reply-To: <427416@nixpkgs.nixlore.dev>
References: <427416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/427416#issuecomment-3111637621
X-GitHub-Login: rajil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have that,

```
# systemctl status pcscd
● pcscd.service - PC/SC Smart Card Daemon
     Loaded: loaded (/etc/systemd/system/pcscd.service; linked; preset: ignored)
    Drop-In: /nix/store/j2q539h17rxv6r2316p2cxhf0ab3vi03-system-units/pcscd.service.d
             └─overrides.conf
     Active: active (running) since Wed 2025-07-23 21:17:24 EDT; 13s ago
 Invocation: 20f4a0991e37460994bcdc9f39852801
TriggeredBy: ● pcscd.socket
       Docs: man:pcscd(8)
   Main PID: 160717 (pcscd)
         IP: 0B in, 0B out
         IO: 0B read, 0B written
      Tasks: 8 (limit: 114697)
     Memory: 1.8M (peak: 2.9M)
        CPU: 34ms
     CGroup: /system.slice/pcscd.service
             └─160717 /nix/store/4g6ffhx453xdxjcpw168p5mcms1y56n8-pcsclite-with-polkit-2.3.0/bin/pcscd -f -x -c /nix/store/dlff097wb21b7ib195g272in81x3jbhz-reader.conf

```
