From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Modular services: no `pkgs`
Date: Wed, 27 Aug 2025 10:33:44 +0000
Message-ID: <435092.c3227657289@nixpkgs.nixlore.dev>
In-Reply-To: <435092@nixpkgs.nixlore.dev>
References: <435092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435092#issuecomment-3227657289
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 the current pattern allows for that, as it still has an option for the package.

But what is the goal of making the service + package composition a manual operation?
It makes it easier to have mismatched package version + service definition combinations, so that needs to be counteracted by some real world benefit, or it wouldn't make sense.
