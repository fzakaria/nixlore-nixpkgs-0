From: "krishnans2006" <krishnans2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.chipwhisperer: init at 5.7.0
Date: Mon, 27 Oct 2025 14:22:08 +0000
Message-ID: <454070.c3451546857@nixpkgs.nixlore.dev>
In-Reply-To: <454070@nixpkgs.nixlore.dev>
References: <454070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454070#issuecomment-3451546857
X-GitHub-Login: krishnans2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@qzylinra fixed the `with lib;` stuff, am curious why you suggested that change.

Also, updated the `pythonAtLeast` line to be >= 3.7, since according to [PyPI](https://pypi.org/project/chipwhisperer/5.7.0/) the version requirement is `~= 3.7`. Is this okay, or should I remove it entirely?
