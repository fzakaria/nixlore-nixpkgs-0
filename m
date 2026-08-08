From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remind: 06.02.08 -> 06.02.10
Date: Sat, 08 Aug 2026 09:29:36 +0000
Message-ID: <548693.c5225518785@nixpkgs.nixlore.dev>
In-Reply-To: <548693@nixpkgs.nixlore.dev>
References: <548693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548693#issuecomment-5225518785
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nothing is explicitly mentioned on the [upstream project page](https://dianne.skoll.ca/projects/remind/) in regards to (not) packaging for Darwin.

For the sake of simplicity I've changed this PR to fetch the distribution archive using `fetchzip`, which works just fine.
