From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualisation/rosetta: Perserve ArgvZero to fix python virtualenv creation
Date: Wed, 19 Nov 2025 07:09:38 +0000
Message-ID: <463106.c3551124210@nixpkgs.nixlore.dev>
In-Reply-To: <463106@nixpkgs.nixlore.dev>
References: <463106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463106#issuecomment-3551124210
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@winterqt I added a link to the pull request that broke things - does that work for you?

Regarding venv: I would argue that `python.withPackages` actually does create a virtual env under the hood (or I may be missing something).
