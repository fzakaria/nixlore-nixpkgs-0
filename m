From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] boringssl: refactor, add maintainers
Date: Thu, 06 Nov 2025 15:59:50 +0000
Message-ID: <453894.c3498031116@nixpkgs.nixlore.dev>
In-Reply-To: <453894@nixpkgs.nixlore.dev>
References: <453894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453894#issuecomment-3498031116
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It took me a git clone to find the go code in the repo 😂

The Go code is actually only needed for the FIPS compliant build, which we didn't ship in the first place 😅 (so dropping that was an easy choice)
