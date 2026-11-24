From: "oxidase" <oxidase@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_9: 9.2.0 -> 9.3.3
Date: Tue, 24 Nov 2026 13:39:52 +0000
Message-ID: <576696.c7133155965@nixpkgs.nixlore.dev>
In-Reply-To: <576696@nixpkgs.nixlore.dev>
References: <576696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576696#issuecomment-7133155965
X-GitHub-Login: oxidase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hzeller thanks! That are all packages that depend on bazel_9
```
File: pkgs/by-name/pe/perf_data_converter/package.nix
6:3:  bazel_9,
32:11:  bazel = bazel_9;

File: pkgs/by-name/mo/mozc/package.nix
6:3:  bazel_9,
20:11:  bazel = bazel_9;

File: pkgs/by-name/ve/verible/package.nix
6:3:  bazel_9,
51:11:  bazel = bazel_9;
```

could you check again?
