From: "agentultra" <agentultra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dotnetCorePackages.sdk_10_0: Hydra build fails on aarch64-darwin (disk space exhaustion)
Date: Mon, 29 Jun 2026 16:13:59 +0000
Message-ID: <500454.c4834653262@nixpkgs.nixlore.dev>
In-Reply-To: <500454@nixpkgs.nixlore.dev>
References: <500454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500454#issuecomment-4834653262
X-GitHub-Login: agentultra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What are folks using as a work-around for now until this gets resolved? I've tried making a derivation that downloads the compiled SDKs from Microsoft's CDN but the layout needed to get the package to work with `combinePackages` isn't working for me.
> 
> Looks like the linked PRs are merged but the builders haven't built it yet?

Nevermind, seems like it's working now? Maybe this issue can be closed.
