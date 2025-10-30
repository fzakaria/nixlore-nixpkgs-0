From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.locust: 2.37.14 -> 2.42.1 (incl. upgrades of dependencies)
Date: Thu, 30 Oct 2025 23:00:21 +0000
Message-ID: <457006.r3401839373@nixpkgs.nixlore.dev>
In-Reply-To: <457006@nixpkgs.nixlore.dev>
References: <457006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457006#pullrequestreview-3401839373
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I have built locally (x86_64-linux) all modified packages.

I have tested `locust` and the `locust.webui`.

My comments are suggestions related to improving the test coverage of `python-socketio`.

I recommend updating the title of your PR as it is not aligned with the general format of PR titles.

Regarding the addition of the tests to `locust-cloud`, I cherry-picked the commit from the prior PR onto your changes and the tests ran on my machine.

Reviewed-by: magicquark <magicquark@users.noreply.github.com>
