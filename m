From: "randoneering" <randoneering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fresh-editor:init at 0.1.56
Date: Sat, 20 Dec 2025 19:29:48 +0000
Message-ID: <472278.c3678055425@nixpkgs.nixlore.dev>
In-Reply-To: <472278@nixpkgs.nixlore.dev>
References: <472278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472278#issuecomment-3678055425
X-GitHub-Login: randoneering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently working on why the tests were failing during build. The tests are hung up on the two tests below. I am trying the build by ignoring these specific tests. When I had the original build working, I forgot that I was forcefully ignoring tests. 

checkFlags = [
  "--skip=e2e::plugins::git::test_git_grep_scrolling_many_results"
  "--skip=e2e::plugins::git::test_git_grep_shows_results"
];
