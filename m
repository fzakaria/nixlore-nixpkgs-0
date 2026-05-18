From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kopuz: init at 0.6.0
Date: Mon, 18 May 2026 11:38:47 +0000
Message-ID: <518849.r4309758228@nixpkgs.nixlore.dev>
In-Reply-To: <518849@nixpkgs.nixlore.dev>
References: <518849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518849#pullrequestreview-4309758228
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Currently your commits don't match the Nixpkgs convention. You should have two commits:

1. `maintainers: add temidaradev
2. `kopuz: init at 0.5.0`

Currently you have 6 commits, 5 of which need to be squashed into the first. You also need to add yourself to maintainers and init the package in separate commits.
