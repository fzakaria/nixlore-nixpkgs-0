From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.scipy: fix build by disabling a test
Date: Wed, 16 Jul 2025 20:20:45 +0000
Message-ID: <425900.c3080312375@nixpkgs.nixlore.dev>
In-Reply-To: <425900@nixpkgs.nixlore.dev>
References: <425900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425900#issuecomment-3080312375
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Feel free to disable numpy on 3.10 (and older).

> meson-python: error: The package requires Python version >=3.11, running on 3.10.18

It blocks the scipy build there.
