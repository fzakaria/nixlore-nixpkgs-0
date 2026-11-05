From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.usbrelay-py: use Python subproject version
Date: Thu, 05 Nov 2026 14:45:19 +0000
Message-ID: <583631.c6660900069@nixpkgs.nixlore.dev>
In-Reply-To: <583631@nixpkgs.nixlore.dev>
References: <583631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583631#issuecomment-6660900069
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you extend the commit message by saying that the reason for this change is that Python package is distributed in the same source as the C code (shared library and a CLI tool), but its version number in `setup.py` differs from the version of the C code?
