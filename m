From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dislocker: switch to openssl
Date: Sat, 17 Oct 2026 08:26:07 +0000
Message-ID: <575164.r5557004345@nixpkgs.nixlore.dev>
In-Reply-To: <575164@nixpkgs.nixlore.dev>
References: <575164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575164#pullrequestreview-5557004345
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`dislocker-file` can unlock a newly created BitLocker partition in a virtual disk.
```
dislocker.ntfs: DOS/MBR boot sector, code offset 0x52+2, OEM-ID "NTFS    ", sectors/cluster 8, Media descriptor 0xf8, sectors/track 63, heads 255, hidden sectors 128, dos < 4.0 BootSector (0x80), FAT (1Y bit by descriptor); NTFS, sectors/track 63, sectors 518143, $MFT start cluster 21589, $MFTMirror start cluster 2, bytes/RecordSegment 2^(-1*246), clusters/index block 1, serial number 062c2fb02c2f9a27; contains bootstrap BOOTMGR
```

Reviewed-by: ShadowRZ <ShadowRZ@users.noreply.github.com>
