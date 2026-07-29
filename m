From: "rebizzz" <rebizzz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brave, brave-origin: fix overriding
Date: Wed, 29 Jul 2026 14:05:44 +0000
Message-ID: <545834.c5118846951@nixpkgs.nixlore.dev>
In-Reply-To: <545834@nixpkgs.nixlore.dev>
References: <545834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545834#issuecomment-5118846951
X-GitHub-Login: rebizzz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @buckley310 @uskudnik @JeffLabonte, this one's been sitting for a few days now with an approval from @SuperSandro2000 already in. It's currently breaking ```pkgs.brave.override { ... }``` for anyone who needs to customize the brave build, which is blocking NixOS builds for at least a few of us. Would really appreciate a review/approve when you get a chance so we don't have to keep carrying workarounds for it. Thanks!
