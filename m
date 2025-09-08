From: "timon-schelling" <timon-schelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nushell: 0.106.1 -> 0.107.0, nushellPlugins.*: update
Date: Mon, 08 Sep 2025 11:28:36 +0000
Message-ID: <439871.c3265860832@nixpkgs.nixlore.dev>
In-Reply-To: <439871@nixpkgs.nixlore.dev>
References: <439871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439871#issuecomment-3265860832
X-GitHub-Login: timon-schelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Patching nu_plugin crate version should work for some plugins and some nushell updates. I wanted to work on automating that but did not find time to do that last few days.
> 
> Anyways all plugins that break should be marked that way. And plugins that have a compatible version should, in my opinion, be updated in this PR.

I've created a PR that tries to automatically patch `nu-plugin` and `nu-protocol` crate versions. From my testing worked and made all plugins marked as broken work with 0.106.1. I will rebase that pr after this is merged. First tests are also promising for 0.107.0.

https://github.com/NixOS/nixpkgs/pull/441173
