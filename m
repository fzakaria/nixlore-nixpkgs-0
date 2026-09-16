From: "pseudocc" <pseudocc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/v4l2-relayd: fix shellcheck warnings
Date: Wed, 16 Sep 2026 02:54:45 +0000
Message-ID: <563721.r5218042254@nixpkgs.nixlore.dev>
In-Reply-To: <563721@nixpkgs.nixlore.dev>
References: <563721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563721#pullrequestreview-5218042254
X-GitHub-Login: pseudocc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`V4L2_DEVICE_FILE` is a single file path, this PR only fix the `shellcheck` warnings which doesn't change the previous logic.

LGTM, thanks.

Reviewed-by: pseudocc <pseudocc@users.noreply.github.com>
