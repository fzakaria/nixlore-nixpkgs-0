From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix exceptiongroup
Date: Fri, 23 Oct 2026 15:50:31 +0000
Message-ID: <577454.rc4361439949@nixpkgs.nixlore.dev>
In-Reply-To: <577454.patch.2e6e85472444@nixpkgs.nixlore.dev>
References: <577454@nixpkgs.nixlore.dev> <577454.patch.2e6e85472444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577454#discussion_r4361439949
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/exceptiongroup/default.nix b/pkgs/development/python-modules/exceptiongroup/default.nix

We should not make this package `x-unstable` and only pull the patches.
