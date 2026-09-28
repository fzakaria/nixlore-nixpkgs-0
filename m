From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/8]_ceph:_20.2.3_->_20.2.4_(=E2=84=962)?=
Date: Mon, 28 Sep 2026 11:48:43 +0000
Message-ID: <560576.c5869235830@nixpkgs.nixlore.dev>
In-Reply-To: <560576@nixpkgs.nixlore.dev>
References: <560576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560576#issuecomment-5869235830
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you set up LUKS manually and then run `ceph-volume raw prepare` on that block device, shouldn't you get pretty much the same results? (using `ceph-volume raw activate` to generate the working directory for the OSD then)

@benaryorg That is a nice idea! I'm not sure if that was a possibility when I initially set up our Ceph in 2019.

It'd be quite an effort though to test that well for our production setup, so having one machine set up the old way in the NixOS test would help me a lot to ensure that still works.

Another problem I had was this: https://github.com/ceph/ceph/pull/21289#issuecomment-379731433 -- here I was guided to `ceph-ansible` a bit which of course isn't an option for NixOS declarative Ceph.
