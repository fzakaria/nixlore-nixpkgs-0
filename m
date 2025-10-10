From: "SchweGELBin" <SchweGELBin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stoat-desktop: init at 1.1.12; maintainers: add v3rm1n0
Date: Fri, 10 Oct 2025 16:13:27 +0000
Message-ID: <450455.c3390995721@nixpkgs.nixlore.dev>
In-Reply-To: <450455@nixpkgs.nixlore.dev>
References: <450455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450455#issuecomment-3390995721
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `throw` in aliases throws an error, one could also do `revolt-desktop = stoat-desktop;`.
The later wouldn't throw an error but automatically install stoat instead of revolt.

It's probably better to keep revolt-desktop around then.
Point 3 needs to happen, when revolt-desktop gets deprecated and shouldn't be used anymore.
