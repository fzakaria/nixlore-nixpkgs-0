From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bcc: Exception: Failed to compile BPF module <text>
Date: Fri, 21 Nov 2025 12:20:18 +0000
Message-ID: <463712.c3562791997@nixpkgs.nixlore.dev>
In-Reply-To: <463712@nixpkgs.nixlore.dev>
References: <463712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463712#issuecomment-3562791997
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hmm same tcplife (very same `/nix/store/023526yqz5kskn34ykrmj6vfkn8cwfgv-bcc-0.34.0/bin/tcplife` as your logs) works on my system, with kernel 6.12.41
```
$ uname -r
6.12.41
$ which tcplife
/nix/store/023526yqz5kskn34ykrmj6vfkn8cwfgv-bcc-0.34.0/bin/tcplife
$ sudo tcplife
PID   COMM       LADDR           LPORT RADDR           RPORT TX_KB RX_KB MS
0     swapper/15 10.x.y.z        443   10.x.y.z        57498     2     0 50.20
```

I could probably grab it from a vm or something but could you share your /sys/kernel/kheaders.tar.xz ?

EDIT: by the way it definitely needs sudo :)
