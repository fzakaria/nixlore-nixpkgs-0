From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Nixos test driver: Use ty and ruff instead of mypy and pyflakes on test scripts
Date: Mon, 20 Apr 2026 22:13:11 +0000
Message-ID: <509615.r4143843487@nixpkgs.nixlore.dev>
In-Reply-To: <509615@nixpkgs.nixlore.dev>
References: <509615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509615#pullrequestreview-4143843487
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Every single testScript doing `copy_from_vm()` is now broken.

Building the automation myself then to check all the broken test scripts 🤷
