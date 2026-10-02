From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.jupyter-server: disable some timing sensitive tests
Date: Fri, 02 Oct 2026 09:30:28 +0000
Message-ID: <569144.r5390262138@nixpkgs.nixlore.dev>
In-Reply-To: <569144@nixpkgs.nixlore.dev>
References: <569144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569144#pullrequestreview-5390262138
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know there can be false positives, but it would be simpler if you just skip these tests by name (in `disabledTests`)/
