From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: i3ipc (Python)
Date: Wed, 03 Sep 2025 07:43:58 +0000
Message-ID: <437058.c3248075857@nixpkgs.nixlore.dev>
In-Reply-To: <437058@nixpkgs.nixlore.dev>
References: <437058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437058#issuecomment-3248075857
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is it merged right? I just tried and I keep having the same error.

The package builds on `master`. You are probably following one of the unstable channels, which usually lag behind `master` by a few days. You can track how the changes introduced by #438729 propagate to other channels here: https://nixpk.gs/pr-tracker.html?pr=438729.
