From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] python3Packages.roman: fix build with older setuptools_80
Date: Tue, 30 Jun 2026 08:45:13 +0000
Message-ID: <536935.c4841525404@nixpkgs.nixlore.dev>
In-Reply-To: <536935@nixpkgs.nixlore.dev>
References: <536935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536935#issuecomment-4841525404
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Staging-next updates the default setuptools version to 82, which roman doesn't explicitly support in it's pyproject. Both postpatching the pyproject.toml to allow setuptools 82 and this fix worked, I just chose the one that didn't require modifying the project dependencies
