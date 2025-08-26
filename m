From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.lsprotocol: split 2023/2025 and use 2023 by default
Date: Tue, 26 Aug 2025 23:59:02 +0000
Message-ID: <437306.r3157692995@nixpkgs.nixlore.dev>
In-Reply-To: <437306@nixpkgs.nixlore.dev>
References: <437306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437306#pullrequestreview-3157692995
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To my understanding, overriding Python package dependencies for a single Python package should not be done, because there will be a conflict if this package and another both depend on the overridden dependency.

e.g. If a Python application attempts to use `pygls` and another package that has a dependency on `lsprotocol`, there will be a collision.
