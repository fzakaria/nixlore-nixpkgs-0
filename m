From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snapraid: use the smartmontools store path for smartctl
Date: Mon, 19 Oct 2026 21:46:57 +0000
Message-ID: <560654.c6278114536@nixpkgs.nixlore.dev>
In-Reply-To: <560654@nixpkgs.nixlore.dev>
References: <560654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560654#issuecomment-6278114536
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
snapraid smart
SnapRAID SMART report:

   Temp  Power   Error   FP Wear Size
      C OnDays   Count     Level   TB  Serial    Device    Disk
 -----------------------------------------------------------------------
     36   2622       -   5%    -  8.0  AAAAAAA  /dev/sda  d0
     37   2470       -   4%    -  8.0  AAAAAAB  /dev/sdc  d1
     31   2708       -   5%    -  8.0  AAAAAAC  /dev/sde  d3
     30   2454     467   4%    -  8.0  AAAAAAD  /dev/sdb  parity

The FP column is the estimated probability (in percentage) that the disk
is going to fail in the next year.

Probability that at least one disk is going to fail in the next year is 15%.
```

i should better replace /dev/sdb it seems
