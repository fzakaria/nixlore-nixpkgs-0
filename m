From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mgmt: unstable-2022-10-24 -> 1.0.1
Date: Wed, 29 Oct 2025 01:56:02 +0000
Message-ID: <453987.c3459314584@nixpkgs.nixlore.dev>
In-Reply-To: <453987@nixpkgs.nixlore.dev>
References: <453987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453987#issuecomment-3459314584
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've just done a new release, version 1.0.1
> 
> I'm not a Nix expert, but I was told that the Nix project has a bug that it can't do non-tagged releases, so I was told a new tagged release would make it easier for you folks. HTH

Weird, I tried to rebuild it with 1.0.1, but it fails with the same error.

Edit: I can't find `http_server_ui/main.wasm` in the source tree, if that's the problem.
