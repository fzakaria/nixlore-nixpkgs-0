From: "timon-schelling" <timon-schelling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nushell: 0.106.1 -> 0.107.0, nushellPlugins.*: update
Date: Sun, 07 Sep 2025 02:06:53 +0000
Message-ID: <439871.c3263360171@nixpkgs.nixlore.dev>
In-Reply-To: <439871@nixpkgs.nixlore.dev>
References: <439871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439871#issuecomment-3263360171
X-GitHub-Login: timon-schelling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @timon-schelling You mean plugins that are present in nixpkgs too? Because for other plugins it makes little sense to delay the merge, or even prevent breakage as users may just opt to stick to an older nixpkgs-unstable commit if they need compat with _external_ tools. Also two weeks is basically half the development cycle of nushell.

Yes plugins in nixpkgs `nushellPlugins.*`.
I agree that we need a way to merge new nushell version relatively fast. Patching nu_plugin crate version should work for some plugins and some nushell updates.
I wanted to work on automating that but did not find time to do that last few days.

Anyways all plugins that break should be marked that way.
And plugins that have a compatible version should, in my opinion, be updated in this PR.
