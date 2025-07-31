From: "puiyq" <puiyq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beeper: 4.1.1 -> 4.1.20
Date: Thu, 31 Jul 2025 04:09:39 +0000
Message-ID: <429308.c3138499833@nixpkgs.nixlore.dev>
In-Reply-To: <429308@nixpkgs.nixlore.dev>
References: <429308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429308#issuecomment-3138499833
X-GitHub-Login: puiyq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I see in the changelogs, v4.1.36 is mostly UI polish and minor enhancements.
I'd prefer we merge the v4.1.20 PR first, then move to v4.1.36.

Even though the changelog documents everything, having the intermediate version in Git history makes it much easier to revert to a stable state if the latest version introduces a regression.
