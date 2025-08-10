From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.openeo: init at 0.43.0
Date: Sun, 10 Aug 2025 05:44:58 +0000
Message-ID: <432186.c3172388289@nixpkgs.nixlore.dev>
In-Reply-To: <432186@nixpkgs.nixlore.dev>
References: <432186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432186#issuecomment-3172388289
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> your suggestion would make it available for 3.13 and higher

nope, the attr is literally called "disabled", so the package will be _disabled_ for python313+, throwing a `PACKAGE is unavailable for Python PYTHONVERSION` error on them
