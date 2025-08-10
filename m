From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.openeo: init at 0.43.0
Date: Sun, 10 Aug 2025 06:03:38 +0000
Message-ID: <432186.c3172396653@nixpkgs.nixlore.dev>
In-Reply-To: <432186@nixpkgs.nixlore.dev>
References: <432186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432186#issuecomment-3172396653
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the other hand, why should we disable the package on Python 3.13? Yes, it's not listed in `classifiers`, but it's not restricted in `python_requires` either: https://github.com/Open-EO/openeo-python-client/blob/v0.43.0/setup.py#L68
