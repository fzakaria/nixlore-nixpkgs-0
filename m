From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libwebsockets: Fix CMake config for static build
Date: Thu, 09 Apr 2026 15:41:53 +0000
Message-ID: <507822.c4215526219@nixpkgs.nixlore.dev>
In-Reply-To: <507822@nixpkgs.nixlore.dev>
References: <507822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507822#issuecomment-4215526219
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran locally
```console
$ treefmt pkgs/by-name/li/libwebsockets/package.nix
traversed 1 files
emitted 1 files for processing
formatted 0 files (0 changed) in 35ms
```
To me it looks like the linter didn't really fail, but timed out after 10 minutes.
