From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.ament-lint-jazzy: init at 0.17.3-1
Date: Sat, 13 Sep 2025 02:11:27 +0000
Message-ID: <439986.c3287378745@nixpkgs.nixlore.dev>
In-Reply-To: <439986@nixpkgs.nixlore.dev>
References: <439986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439986#issuecomment-3287378745
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have nothing against `fetchPypi`, but here, you're calling `fetchFromGitHub` from the ROS release repo, which is different from original source repo. The code in both repos is the same, but commit history is different and development does not happen in the release repo. What is the reason that you target the release repo instead of the source code one?

I agree that the source repo should be used.
