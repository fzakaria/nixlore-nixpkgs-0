From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.click: 8.3.3 -> 8.4.2
Date: Fri, 09 Oct 2026 22:06:44 +0000
Message-ID: <544890.c6090047361@nixpkgs.nixlore.dev>
In-Reply-To: <544890@nixpkgs.nixlore.dev>
References: <544890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544890#issuecomment-6090047361
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Click is notoriously bad at backwards compatibility.

I'd like to emphasize this. Click updates need to pass through python-updates, where we test and gauge support and revert as needed.
