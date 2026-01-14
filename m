From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Wed, 14 Jan 2026 23:18:01 +0000
Message-ID: <479368.c3752148403@nixpkgs.nixlore.dev>
In-Reply-To: <479368@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#issuecomment-3752148403
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it make sense to give access to the `hytale-launcher-unwrapped` package and also the possibility to override `unwrapped` from the wrapped package `hytale-launcher`? Or will this be a non-issue once this is merged?

In the end it should be a non-issue, but it would be still nice to allow overriding the source. I think we just need to set the set it inside `buildFHSEnv` and update the references to it, this would be simpler to do after https://github.com/NixOS/nixpkgs/pull/479368#discussion_r2687685015.
