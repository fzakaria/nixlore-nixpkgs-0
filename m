From: "Scandiravian" <Scandiravian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python313Packages.python-etcd
Date: Thu, 15 Jan 2026 09:38:26 +0000
Message-ID: <480064.c3753784048@nixpkgs.nixlore.dev>
In-Reply-To: <480064@nixpkgs.nixlore.dev>
References: <480064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480064#issuecomment-3753784048
X-GitHub-Login: Scandiravian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `etcd` is advertised as an optional dependency of Patroni; we use Zookeeper instead. But I can maybe take a look at this at a later date.

Thanks for replying. Are you able to build Patroni on unstable? I don't use `etcd` either, but since nix can't see which dependencies are used at runtime, it will still try to build it using the broken package.
