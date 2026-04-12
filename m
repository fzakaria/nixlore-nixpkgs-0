From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcachefs-tools: 1.37.4 -> 1.37.5
Date: Sun, 12 Apr 2026 16:47:20 +0000
Message-ID: <509076.c4231952064@nixpkgs.nixlore.dev>
In-Reply-To: <509076@nixpkgs.nixlore.dev>
References: <509076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509076#issuecomment-4231952064
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like Ofborg NixOS tests are failing.

CC @koverstreet
```
error: Cannot build '/nix/store/fphl3wyhb6vx4ppl9v146a6ghvlpa0gq-vm-test-run-installer-bcachefs-multi.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/4i3k1azims221xbpk0mi46pfsmsjw1kq-vm-test-run-installer-bcachefs-multi
       Last 25 log lines:
       >   Rotational:                              1
       >   Btree allocated bitmap blocksize:        1
       >   Btree allocated bitmap:                  0000000000000000000000000000000000000000000000000000000000000000
       >   Durability:                              1
       >   Discard:                                 1
       >   Freespace initialized:                   0
       >   Resize on mount:                         0
       >   Last device name:
       >   Last device model:
       >   Last device serial:
       > bcachefs (/dev/vda3): error reading superblock: Device or resource busy3error starting filesystem: Device or resource busy
       >
       > !!! Traceback (most recent call last):
       > !!!   File "<string>", line 13, in <module>
       > !!!     installer.succeed(
       > !!! 
```
