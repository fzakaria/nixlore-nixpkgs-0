From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sleuthkit: 4.12.1 -> 4.14.0
Date: Wed, 24 Dec 2025 02:45:12 +0000
Message-ID: <426123.c3688473616@nixpkgs.nixlore.dev>
In-Reply-To: <426123@nixpkgs.nixlore.dev>
References: <426123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426123#issuecomment-3688473616
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Aleksanaa/nixpkgs-review-gha/actions/runs/20464073053

`aarch64-darwin` took too long.

`ghidra-extensions.ghidraninja-ghidra-scripts` fails on linux, which already has a dependency failure on master.

`autopsy` fails on `x86_64-linux` and `x86_64-darwin`, looks like we also have to update it.
