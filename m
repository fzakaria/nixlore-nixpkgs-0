From: "oxidase" <oxidase@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel_9: 9.2.0 -> 9.3.3
Date: Tue, 03 Nov 2026 07:00:18 +0000
Message-ID: <576696.rc4451747483@nixpkgs.nixlore.dev>
In-Reply-To: <576696.rc4433069339@nixpkgs.nixlore.dev>
References: <576696@nixpkgs.nixlore.dev> <576696.rc4433069339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576696#discussion_r4451747483
X-GitHub-Login: oxidase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bazel_9/package.nix b/pkgs/by-name/ba/bazel_9/package.nix

nice catch! looks like it is related to https://github.com/bazelbuild/bazel/issues/32159 where most of entries are deflated now instead of stored.
