From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPython*: run runtime dependency check hook for wheels
Date: Mon, 19 Jan 2026 18:21:53 +0000
Message-ID: <480159.c3769629689@nixpkgs.nixlore.dev>
In-Reply-To: <480159@nixpkgs.nixlore.dev>
References: <480159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480159#issuecomment-3769629689
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If this regresses any wheel, check if the package can be updated to allow for matching dependencies. If not, there is the  `pythonRelaxDeps` escape hatch.
