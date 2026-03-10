From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnujump: move icon to spec-compliant location
Date: Tue, 10 Mar 2026 19:57:49 +0000
Message-ID: <498411.rc2914117671@nixpkgs.nixlore.dev>
In-Reply-To: <498411.rc2909861659@nixpkgs.nixlore.dev>
References: <498411@nixpkgs.nixlore.dev> <498411.rc2909861659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498411#discussion_r2914117671
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnujump/gnujump.png b/pkgs/by-name/gn/gnujump/gnujump.png

Weird, it works for me:
```console
$ nix run nixpkgs#oxipng -- -z gnujump.png
Removing bKGD chunk as it no longer matches the image data
Files processed: 1/1   
Input size: 479 bytes
Output size: 448 bytes
Total saved: 31 bytes (6.47%)
```
And with a high `--zi` it can even shave off an extra byte :D

Here's the output

https://github.com/user-attachments/assets/c8c3014f-f0b1-4500-88f4-d2d544462f09
