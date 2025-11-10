From: "melvyn2" <melvyn2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.xmlschema: 4.1.0 -> 4.2.0
Date: Mon, 10 Nov 2025 02:10:38 +0000
Message-ID: <452743.c3509140515@nixpkgs.nixlore.dev>
In-Reply-To: <452743@nixpkgs.nixlore.dev>
References: <452743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452743#issuecomment-3509140515
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`djangosaml2` is not used by any other package so it should be somewhat safe to mark `pysaml2` as broken and wait for a solution, for what involves me. I originally added it for `seafile-server` which has been removed.
