From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tootik: 0.19.7 -> 0.20.1
Date: Mon, 24 Nov 2025 17:10:58 +0000
Message-ID: <464600.c3571852475@nixpkgs.nixlore.dev>
In-Reply-To: <464600@nixpkgs.nixlore.dev>
References: <464600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464600#issuecomment-3571852475
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 464600`
Commit: [`de040cbdbeb6def3055fb08b48b3a0344b60ece6`](https://github.com/NixOS/nixpkgs/commit/de040cbdbeb6def3055fb08b48b3a0344b60ece6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/de040cbdbeb6def3055fb08b48b3a0344b60ece6..pull/464600/head))
Merge: [`6c0cc8d7574d3ca7c7e1b961238a50f58dad3c8b`](https://github.com/NixOS/nixpkgs/commit/6c0cc8d7574d3ca7c7e1b961238a50f58dad3c8b)

Logs: https://github.com/sikmir/nixpkgs-review-gha/actions/runs/19642362325

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tootik

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tootik

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- tootik

---

Error logs: `x86_64-darwin`

tootik
<pre>2025/11/24 17:10:25 INFO Successfully sent an activity from=https://a.localdomain/user/alice inbox=https://b.localdomain/inbox/nobody activity=https://a.localdomain/post/019ab6d8-62b4-7cd9-ab51-ffc88d6bd869#delete
2025/11/24 17:10:25 INFO Successfully delivered an activity to all recipients id=https://a.localdomain/post/019ab6d8-62b4-7cd9-ab51-ffc88d6bd869#delete
2025/11/24 17:10:25 INFO Viewing outbox request.path=/users/outbox/a.localdomain/user/alice request.user=alice actor=https://a.localdomain/user/alice offset=0
2025/11/24 17:10:25 INFO Updating old cache entry for actor id=https://a.localdomain/user/alice
2025/11/24 17:10:25 INFO Looking up user name=alice
2025/11/24 17:10:25 INFO Received delete request activity.id=https://a.localdomain/post/019ab6d8-62b4-7cd9-ab51-ffc88d6bd869#delete activity.type=Delete activity.actor=https://a.localdomain/user/alice activity.object.kind=object activity.object.id=https://a.localdomain/post/019ab6d8-62b4-7cd9-ab51-ffc88d6bd869 activity.object.type=Note activity.object.attributed_to=&quot;&quot; deleted=https://a.localdomain/post/019ab6d8-62b4-7cd9-ab51-ffc88d6bd869
2025/11/24 17:10:25 INFO Forwarding activity to followers of thread starter domain=b.localdomain activity=https://a.localdomain/post/019ab6d8-62b4-7cd9-ab51-ffc88d6bd869#delete note=https://a.localdomain/post/019ab6d8-62b4-7cd9-ab51-ffc88d6bd869 thread=https://b.localdomain/post/019ab6d8-6289-72fd-a486-feb30c66c1f2 starter=https://b.localdomain/user/carol
2025/11/24 17:10:25 INFO Successfully delivered an activity to all recipients id=https://a.localdomain/post/019ab6d8-62b4-7cd9-ab51-ffc88d6bd869#delete
2025/11/24 17:10:25 INFO Resolving user ID request.path=/users/resolve request.user=alice host=a.localdomain name=alice
2025/11/24 17:10:25 INFO Viewing outbox request.path=/users/outbox/a.localdomain/user/alice request.user=alice actor=https://a.localdomain/user/alice offset=0
2025/11/24 17:10:25 INFO Resolving user ID request.path=/users/resolve request.user=bob host=a.localdomain name=alice
2025/11/24 17:10:25 INFO Viewing outbox request.path=/users/outbox/a.localdomain/user/alice request.user=bob actor=https://a.localdomain/user/alice offset=0
2025/11/24 17:10:25 INFO Resolving user ID request.path=/users/resolve request.user=carol host=a.localdomain name=alice
2025/11/24 17:10:25 INFO Updating old cache entry for actor id=https://a.localdomain/user/alice
2025/11/24 17:10:25 INFO Looking up resource resource=alice@a.localdomain user=alice
2025/11/24 17:10:25 INFO Looking up user name=alice
2025/11/24 17:10:25 INFO Viewing outbox request.path=/users/outbox/a.localdomain/user/alice request.user=carol actor=https://a.localdomain/user/alice offset=0
FAIL
FAIL	github.com/dimkr/tootik/cluster	25.174s
FAIL</pre>

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- tootik
