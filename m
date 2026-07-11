From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ntfs: install userspace utils for the new NTFS (NTFSPLUS) driver
Date: Sat, 11 Jul 2026 06:57:16 +0000
Message-ID: <538047.c4943280053@nixpkgs.nixlore.dev>
In-Reply-To: <538047@nixpkgs.nixlore.dev>
References: <538047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538047#issuecomment-4943280053
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯  lsmod | grep -E "ntfs|ntfs3"
ntfs                  368640  1

❯  mount | grep -E "ntfs|ntfs3" 
/dev/nvme0n1p4 on /mnt/WD-Shared type ntfs (rw,relatime,uid=1000,gid=100,fmask=0137,dmask=027,iocharset=utf8,case_sensitive,errors=continue,mft_zone_multiplier=1)
```

Merging. Seems to just fine here.
