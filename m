From: "nagapraneethk" <nagapraneethk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.random-user-agent: remove
Date: Fri, 17 Oct 2025 17:28:53 +0000
Message-ID: <452990.c3416459873@nixpkgs.nixlore.dev>
In-Reply-To: <452990@nixpkgs.nixlore.dev>
References: <452990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452990#issuecomment-3416459873
X-GitHub-Login: nagapraneethk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Note on CI Failures

The failing "Eval" checks are expected because this PR removes `random-user-agent`, which breaks its only reverse dependency `conkeyscan`. 

As mentioned in the PR description, I plan to submit a follow-up PR to fix `conkeyscan` by either:
1. Updating it to use `fake-useragent` as an alternative
2. Removing it if maintainers determine it's also unmaintained

The successful "Build" checks confirm that the removal itself is clean and doesn't break any other packages.
