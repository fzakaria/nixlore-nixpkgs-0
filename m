From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.posthog: 7.71.0 -> 7.91.1
Date: Fri, 13 Nov 2026 00:31:26 +0000
Message-ID: <578265.c6840101031@nixpkgs.nixlore.dev>
In-Reply-To: <578265@nixpkgs.nixlore.dev>
References: <578265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578265#issuecomment-6840101031
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ## `nixpkgs-review` result
> Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).
> 
> Command: `nixpkgs-review pr 578265 --checkout commit` Commit: `420840639cebbcce1f7cf65437c89643cc8db1e1`
> 
> ### `aarch64-darwin`
> ❌ 17 packages failed to build:
> * aider-chat-with-bedrock
> * aider-chat
> * aider-chat-with-playwright
> * aider-chat-with-browser
> * aider-chat-with-help
> * aider-chat-full
> * python313Packages.jupysql-plugin
> * python313Packages.ploomber-core
> * python314Packages.jupysql-plugin
> * python314Packages.ploomber-core
> * python314Packages.posthog
> * python313Packages.jupysql
> * python314Packages.jupysql
> * tftui
> * python313Packages.posthog
> * vectorcode
> * vimPlugins.vectorcode-nvim

It's a unitetst/mock failure, see #587444
