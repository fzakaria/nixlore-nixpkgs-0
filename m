From: "robsliwi" <robsliwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ansible_2_17
Date: Tue, 09 Sep 2025 18:18:47 +0000
Message-ID: <441244.c3271803082@nixpkgs.nixlore.dev>
In-Reply-To: <441244@nixpkgs.nixlore.dev>
References: <441244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/441244#issuecomment-3271803082
X-GitHub-Login: robsliwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was some work done within the last days to change the build for ansible, including 2.16 and 2.17 with https://github.com/NixOS/nixpkgs/pull/440320.
This has not landed in `nixpkgs-unstable` yet, the progress can be tracked for example at https://nixpk.gs/pr-tracker.html?pr=440320.

If you want a shell with ansible 2.16 within a shell you could use `nix-shell -p ansible_2_16 -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/e6f23dc08d3624daab7094b701aa3954923c6bbb.tar.gz`, for 2.17 `nix-shell -p ansible_2_17 -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/e6f23dc08d3624daab7094b701aa3954923c6bbb.tar.gz`. Does this help?
