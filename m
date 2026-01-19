From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `dotnetCorePackages.sdk_9_0-source` since Y2026 #479348
Date: Mon, 19 Jan 2026 17:36:18 +0000
Message-ID: <481603.c3769500950@nixpkgs.nixlore.dev>
In-Reply-To: <481603@nixpkgs.nixlore.dev>
References: <481603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481603#issuecomment-3769500950
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But dotnetCorePackages.sdk_9_0-source is bootstrapping build that requires building previous version 9.0.111 of SDK that affected by Y2026 to build the updated version 9.0.113.

It does use the previous version to bootstrap itself, but I don't think the bootstrap SDK needs to be updated.  Everything looks good to me on hydra, and with my local builds.
