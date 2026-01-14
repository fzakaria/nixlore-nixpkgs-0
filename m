From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code-router: use `nodejs` instead of `nodejs_20`
Date: Wed, 14 Jan 2026 08:44:22 +0000
Message-ID: <479833.c3748445553@nixpkgs.nixlore.dev>
In-Reply-To: <479833@nixpkgs.nixlore.dev>
References: <479833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479833#issuecomment-3748445553
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the motivation behind this change? Is it because Node.js 20 EOL is approaching?

That's exactly that, I'd like to be able to remove nodejs_20 before 26.05 release freeze, and there are a number of packages to migrate
