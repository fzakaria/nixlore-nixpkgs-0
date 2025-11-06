From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] workflows: remove owner app
Date: Thu, 06 Nov 2025 14:47:33 +0000
Message-ID: <459115.r3428566048@nixpkgs.nixlore.dev>
In-Reply-To: <459115@nixpkgs.nixlore.dev>
References: <459115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459115#pullrequestreview-3428566048
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I liked the encapsulation of permissions we had, before the `nixpkgs-ci` app was given owner permissions (from a security perspective).

However I appreciate having needing two apps was incompatible with `bot.js`. If the `nixpkgs-ci` app has owner permissions, then yes, the owner app is redundant and can be removed (this PR).

The resulting single-app paradigm is undeniably simpler.
