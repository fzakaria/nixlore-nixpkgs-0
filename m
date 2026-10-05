From: "lennartmueh" <lennartmueh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/doc: recommend formatting ext4 disks with a lower bytes-per-inode ratio
Date: Mon, 05 Oct 2026 15:58:58 +0000
Message-ID: <566013.r5417232023@nixpkgs.nixlore.dev>
In-Reply-To: <566013@nixpkgs.nixlore.dev>
References: <566013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566013#pullrequestreview-5417232023
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@herbetom:

> 1.6% being different amounts for different sizes comes somewhat natural with percent values. 🙈

Oh, meant use cases because of the ratio (how many files <-> how many inodes), not the amounts.

> Personally i […] probably would choose zfs.

I agree, or a separate partition, everything more worthwhile than ext4… :)

Sorry for blocking this earlier, thanks a lot for the exchange on this. Left some suggestions for the wording. What do you think?
