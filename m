From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sanic: disable failing test on darwin
Date: Tue, 24 Feb 2026 21:07:04 +0000
Message-ID: <479175.c3954732554@nixpkgs.nixlore.dev>
In-Reply-To: <479175@nixpkgs.nixlore.dev>
References: <479175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479175#issuecomment-3954732554
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The relevant version bumps have landed on master. I'm handling the remaining changes as follows:

- I've put the remaining tracerite changes in https://github.com/NixOS/nixpkgs/pull/493785, should make them easier to review
- I've updated this PR to contain only the remaining changes to `sanic`, i.e., disabling the `test_validate_group_sets_gid` test to fix the build on darwin.

@p0lyw0lf Can you please check if this fix still works for you?
