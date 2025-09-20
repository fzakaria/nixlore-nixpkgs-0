From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] linphonePackages: update & refactor
Date: Sat, 20 Sep 2025 14:02:23 +0000
Message-ID: <444603.r3249038914@nixpkgs.nixlore.dev>
In-Reply-To: <444603@nixpkgs.nixlore.dev>
References: <444603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444603#pullrequestreview-3249038914
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for this large PR! I can tell it's a lot of work.

I don't have any blocking comments, but I would like answers for the questions I have in this PR, and would appreciate it if you accepted some of the suggestions.

My only really substantial piece of feedback is that I don't know if `linphonePackages` really needs to exist. Pulling all the various vendored libraries into a scope is a really good idea. It can happen inside of `pkgs/by-name/li/linphone`, keeping the rules of `by-name`. After all, it'd be pretty unexpected to have other applications make use of linphone versions outside of the derivation, right? Other than plugins.
