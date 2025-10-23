From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wox: fix hotkey-manager-linux's build failure with Clang 21
Date: Thu, 23 Oct 2025 20:51:50 +0000
Message-ID: <454152.c3439116981@nixpkgs.nixlore.dev>
In-Reply-To: <454152@nixpkgs.nixlore.dev>
References: <454152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454152#issuecomment-3439116981
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ❌ 1 package failed to build:
>    multipass

This PR introduced a new failure for `multipass`, which I worked around (it's a little ugly, suggestions are welcome).

`multipass` also fails on master (https://hydra.nixos.org/build/310517165), I don't plan to fix it in this PR.
