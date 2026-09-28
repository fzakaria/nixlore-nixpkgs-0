From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/8]_ceph:_20.2.3_->_20.2.4_(=E2=84=962)?=
Date: Mon, 28 Sep 2026 11:00:34 +0000
Message-ID: <560576.r5337559248@nixpkgs.nixlore.dev>
In-Reply-To: <560576@nixpkgs.nixlore.dev>
References: <560576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560576#pullrequestreview-5337559248
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I think this is better than my PR #554686, and it shows how to use the new key approach recommended upstream, so merging this.

@benaryorg  I have one request:

* That we in the future re-add a test that does OSD creation via NOT `ceph-volume`.

  Because my org's setup does not use `ceph-volume` as it was (still is?) not flexible enough to work on top of our own LUKS encryption.

I added that request also to https://github.com/NixOS/nixpkgs/issues/420491#issue-3182265170

Reviewed-by: nh2 <nh2@users.noreply.github.com>
