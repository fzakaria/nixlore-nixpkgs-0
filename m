From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python313Packages.tkinter: fix build for python 3.10 and 3.11, enable tests
Date: Sun, 05 Oct 2025 12:06:20 +0000
Message-ID: <442184.c3369012132@nixpkgs.nixlore.dev>
In-Reply-To: <442184@nixpkgs.nixlore.dev>
References: <442184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442184#issuecomment-3369012132
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The staging branch accumulates expensive rebuilds, which get processed in batch on the staging-next branch. These cycles take roughly two weeks each.
