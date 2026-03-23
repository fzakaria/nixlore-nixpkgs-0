From: "savtrip" <savtrip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pre-commit: fix meta hooks on non-NixOS Nix installs
Date: Mon, 23 Mar 2026 11:41:58 +0000
Message-ID: <501148.c4109993851@nixpkgs.nixlore.dev>
In-Reply-To: <501148@nixpkgs.nixlore.dev>
References: <501148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501148#issuecomment-4109993851
X-GitHub-Login: savtrip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @vringar, I looked at the PR, I was unable to replicate the meta repo problems you faced on my local nix. However, the fix does look fine to me as it does indeed replicate the same fix here: https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/pr/pre-commit/pygrep-pythonpath.patch

My nix-review failed on seemingly unrelated packages.

We'll see what another dev says about the changes but they look fine to me.
