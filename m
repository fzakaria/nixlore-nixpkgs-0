From: "spiage" <spiage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos: allow more things to be disabled
Date: Sun, 10 Aug 2025 20:10:43 +0000
Message-ID: <429695.c3172865152@nixpkgs.nixlore.dev>
In-Reply-To: <429695@nixpkgs.nixlore.dev>
References: <429695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429695#issuecomment-3172865152
X-GitHub-Login: spiage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi!
I have no words... 
@nikstur @misuzu @arianvp 
```
spiage in  a7 in ~ via  v3.13.5 via 💠 default took 8m59s
❯ date
-bash: date: command not found

spiage in  a7 in ~ via  v3.13.5 via 💠 default
❯ sleep 10
-bash: sleep: command not found

spiage in  a7 in ~ via  v3.13.5 via 💠 default
❯ df -h
-bash: df: command not found
```
```
Version 35337 -> 35338:
  coreutils-full: 9.7 → ∅, -13446.2 KiB
  cpio: 2.15 → ∅, -1124.7 KiB
  ed: 1.21.1 → ∅, -143.5 KiB
  mkpasswd: 5.6.4 → ∅, -31.5 KiB
  patch: 2.8 → ∅, -199.5 KiB
  time: 1.9 → ∅, -67.8 KiB
```
