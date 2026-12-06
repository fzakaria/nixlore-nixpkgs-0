From: "BIOS9" <BIOS9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slinktool: 4.5.0 -> 5.1.0
Date: Sun, 06 Dec 2026 02:49:30 +0000
Message-ID: <598175.c7450239000@nixpkgs.nixlore.dev>
In-Reply-To: <598175@nixpkgs.nixlore.dev>
References: <598175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598175#issuecomment-7450239000
X-GitHub-Login: BIOS9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Basic functionality test:

Version and seedlink server checks
```shell
❯ ./result/bin/slinktool -V
slinktool version: 5.1.0

❯ ./result/bin/slinktool -L geofon.gfz.de
Capabilities:
  SLPROTO:4.0
  TIME
Formats:
  3: application/vnd.fdsn.mseed3
    D: data/generic
1D_SYRAU     SYRAU
1D_WBERG     WBERG
2Q_BUAD      BUAD
2Q_SIV4      SIV4
AW_VNA1      Station Neumayer OBS, Antarctica
AW_VNA2      Station Neumayer Watz-Array Centre, Antarctica
AW_VNA3      Station Neumayer Olymp, Antarctica
AW_VNAA1     Station Neumayer Watz-Array A1, Antarctica
AW_VNAA2     Station Neumayer Watz-Array A2, Antarctica
AW_VNAA3     Station Neumayer Watz-Array A3, Antarctica
AW_VNAB1     Station Neumayer Watz-Array B1, Antarctica
AW_VNAB2     Station Neumayer Watz-Array B2, Antarctica
AW_VNAB3     Station Neumayer Watz-Array B3, Antarctica
...
```
