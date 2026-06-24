From: "rebmit" <rebmit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinny{-unwrapped,-desktop}: 4.12.2 -> 4.12.3
Date: Wed, 24 Jun 2026 09:37:18 +0000
Message-ID: <534269.c4787867679@nixpkgs.nixlore.dev>
In-Reply-To: <534269@nixpkgs.nixlore.dev>
References: <534269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534269#issuecomment-4787867679
X-GitHub-Login: rebmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Simply applying `del(.plugins.updater)` [won't work](https://github.com/cinnyapp/cinny/issues/3004) in v4.12.3. ~~Should we wait for https://github.com/cinnyapp/cinny-desktop/pull/598 and use the following instead?~~ `cinny-desktop` v4.12.5 is now released with https://github.com/cinnyapp/cinny-desktop/pull/598.

```nix
buildNoDefaultFeatures = true;
buildFeatures = [ "custom-protocol" ];
```
