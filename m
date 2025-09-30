From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tuist: 4.53.4 -> 4.79.7
Date: Tue, 30 Sep 2025 10:41:17 +0000
Message-ID: <439146.r3283926921@nixpkgs.nixlore.dev>
In-Reply-To: <439146@nixpkgs.nixlore.dev>
References: <439146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439146#pullrequestreview-3283926921
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested on `aarch64-darwin`, all good:
```console
$ xcode-select -p
$ ~/.cache/nixpkgs-review/pr-439146/results/tuist-aarch64-darwin/bin/tuist version
$ cd /tmp
$ mkdir TuistTest
$ cat >TuistTest/Project.swift <<EOF
import ProjectDescription
let project = Project(name: "Test", targets: [])
EOF
$ cd TuistTest/
$ git init
Initialized empty Git repository in /private/tmp/TuistTest/.git/
$ ~/.cache/nixpkgs-review/pr-439146/results/tuist-aarch64-darwin/bin/tuist generate --no-open
Loading and constructing the graph
It might take a while if the cache is empty
Using cache binaries for the following targets: 
Generating workspace Test.xcworkspace
Generating project Test
Total time taken: 3.132s


✔ Success 
  Project generated. 
$ ls -1a
.
..
.git
Project.swift
Test.xcodeproj
Test.xcworkspace
```
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 439146`
Commit: `69f0824c8c7c362192f74e42dbcb4385f487e61b`

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- tuist

Reviewed-by: DimitarNestorov <DimitarNestorov@users.noreply.github.com>
