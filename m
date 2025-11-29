From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: remove unused dependency from httpcore
Date: Sat, 29 Nov 2025 20:13:38 +0000
Message-ID: <466339.r3520813525@nixpkgs.nixlore.dev>
In-Reply-To: <466339@nixpkgs.nixlore.dev>
References: <466339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466339#pullrequestreview-3520813525
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks!

Also, I don't know what's usually done in these situations, but should a PR be made to staging and staging-25.11 that reverts these changes? Will you take care of that?

~~EDIT: I have a nixpkgs-review running for systems other than x86_64-linux and it appears that ceph and qemu_full still don't build in those systems... [aarch64-linux](https://github.com/limwa/nixpkgs-review-gha/actions/runs/19787851750/job/56696759391), for instance~~

EDIT2: nvm, it's a problem with scipy, all good!

Reviewed-by: limwa <limwa@users.noreply.github.com>
