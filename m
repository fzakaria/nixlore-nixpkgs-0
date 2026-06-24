From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_openafs:_1.8.15_=E2=86=92_1.8.16,_patch_for_Lin?= =?utf-8?q?ux_kernel_7.1?=
Date: Wed, 24 Jun 2026 09:20:41 +0000
Message-ID: <532895.c4787741095@nixpkgs.nixlore.dev>
In-Reply-To: <532895@nixpkgs.nixlore.dev>
References: <532895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532895#issuecomment-4787741095
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandroBot Looks like your build failed with a transient network error.

https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/28086512215/job/83153740205

```
  openafs> curl: (28) Failed to connect to www.openafs.org port 443 after 134957 ms: Could not connect to server
  openafs> curl: (28) Failed to connect to www.openafs.org port 443 after 134961 ms: Could not connect to server
  openafs> Warning: Problem : timeout. Retrying in 1 second. 3 retries left.
  openafs> Warning: Problem : timeout. Retrying in 1 second. 3 retries left.
  openafs> curl: (28) Failed to connect to www.openafs.org port 443 after 134165 ms: Could not connect to server
  openafs> Warning: Problem : timeout. Retrying in 2 seconds. 2 retries left.
  openafs> curl: (28) Failed to connect to www.openafs.org port 443 after 134165 ms: Could not connect to server
  openafs> Warning: Problem : timeout. Retrying in 2 seconds. 2 retries left.
  openafs> curl: (28) Failed to connect to www.openafs.org port 443 after 133164 ms: Could not connect to server
  openafs> Warning: Problem : timeout. Retrying in 4 seconds. 1 retry left.
  openafs> curl: (28) Failed to connect to www.openafs.org port 443 after 133164 ms: Could not connect to server
  openafs> Warning: Problem : timeout. Retrying in 4 seconds. 1 retry left.
  openafs> curl: (28) Failed to connect to www.openafs.org port 443 after 135258 ms: Could not connect to server
  openafs> curl: (28) Failed to connect to www.openafs.org port 443 after 135258 ms: Could not connect to server
  openafs> error: cannot download openafs-1.8.16-doc.tar.bz2 from any mirror
  openafs> error: cannot download openafs-1.8.16-src.tar.bz2 from any mirror
  error: Cannot build '/nix/store/r4kq53fs694whd4gw42gf3n5062f8kbs-openafs-1.8.16-src.tar.bz2.drv'.
```
