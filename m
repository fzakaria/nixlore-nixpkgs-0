From: "kaynetik" <kaynetik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazelisk: fix version injection
Date: Thu, 09 Apr 2026 17:51:39 +0000
Message-ID: <508368.r4084361234@nixpkgs.nixlore.dev>
In-Reply-To: <508368@nixpkgs.nixlore.dev>
References: <508368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508368#pullrequestreview-4084361234
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM! 👍🏻 

Did the complete sweep; also tested manually.

```bash
2026/04/09 19:46:30 Downloading https://releases.bazel.build/9.0.1/release/bazel-9.0.1-darwin-arm64...
Bazelisk version: v1.28.1
WARNING: Invoking Bazel in batch mode since it is not invoked from within a workspace (below a directory having a MODULE.bazel file).
Extracting Bazel installation...
OpenJDK 64-Bit Server VM warning: Options -Xverify:none and -noverify were deprecated in JDK 13 and will likely be removed in a future release.
Build label: 9.0.1
Build target: @@//src/main/java/com/google/devtools/build/lib/bazel:BazelServer
Build time: Tue Mar 10 16:56:10 2026 (1773161770)
Build timestamp: 1773161770
Build timestamp as int: 1773161770
```

So it is aligned with the release from January.

Reviewed-by: kaynetik <kaynetik@users.noreply.github.com>
