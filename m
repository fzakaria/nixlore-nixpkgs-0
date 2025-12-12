From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.chromadb: 1.3.5 -> 1.3.6
Date: Fri, 12 Dec 2025 03:12:35 +0000
Message-ID: <469975.c3644721536@nixpkgs.nixlore.dev>
In-Reply-To: <469975@nixpkgs.nixlore.dev>
References: <469975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469975#issuecomment-3644721536
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> i tried to manually nix-build and had the same failed test_schema.py case as in your nixpkgs-review 

No worries, just let us know about build errors next time so we can help. 

I'm re-running the build without the sandbox (`--option sandbox false`) to see if that works. (The monkey-patching makes me suspicious as it requires modifying the compiled code.)
