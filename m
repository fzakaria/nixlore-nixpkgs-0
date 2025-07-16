From: "fnune" <fnune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinentry-kwallet: init at 3.03
Date: Wed, 16 Jul 2025 17:24:37 +0000
Message-ID: <425755.c3079553502@nixpkgs.nixlore.dev>
In-Reply-To: <425755@nixpkgs.nixlore.dev>
References: <425755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425755#issuecomment-3079553502
X-GitHub-Login: fnune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why not use `kwalletcli` itself? the module doesn't seem to have any specific checks/assertions

The goal of this package is to produce something that can be passed to `programs.gnupg.agent.pinentryPackage`, and the main binary in `kwalletcli` is not that. However, the `kwalletcli` includes a compatible binary, it's just it's not the main binary in the package. So this package solves for that.
