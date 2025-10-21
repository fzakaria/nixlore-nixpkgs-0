From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.mercantile: cleanup
Date: Tue, 21 Oct 2025 20:15:31 +0000
Message-ID: <454113.c3429405910@nixpkgs.nixlore.dev>
In-Reply-To: <454113@nixpkgs.nixlore.dev>
References: <454113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454113#issuecomment-3429405910
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin failures are tracing back to ~~the pytest-asyncio bump and/or the pytest-httpx~~ click 8.2.0.
