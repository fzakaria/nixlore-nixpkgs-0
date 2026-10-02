From: "novalkun" <novalkun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zoom-us: 7.1.5.4332 -> 7.2.1.5760, fix missing libuuid and trim the FHS environment
Date: Fri, 02 Oct 2026 07:32:14 +0000
Message-ID: <568883.r5389286772@nixpkgs.nixlore.dev>
In-Reply-To: <568883@nixpkgs.nixlore.dev>
References: <568883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568883#pullrequestreview-5389286772
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the fix. I independently downloaded both artifacts and confirmed the hashes (`x86_64-linux` -> `Nuh5j0L1bqinPHcqrFlKMPFqGqTRUdYVdrPcgufS5Qo=`, `aarch64-darwin` -> `/xXZJu9acUxmg8wj7WKKfC/EPQgKiKxUr04gC6A6JFY=`), and that `zoom`, `ZoomClips` and `ZoomWebviewHost` reference `libuuid.so.1`, which `util-linux`'s `lib` output provides. The test improvement is a nice touch and matches what the update bot's failing `passthru` test showed.

Looks good to me overall. Two optional, non-blocking questions below.
