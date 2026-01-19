From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ibus march, mtune
Date: Mon, 19 Jan 2026 16:42:10 +0000
Message-ID: <474411.c3769291993@nixpkgs.nixlore.dev>
In-Reply-To: <474411@nixpkgs.nixlore.dev>
References: <474411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474411#issuecomment-3769291993
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this might be due to high parallelity. It would be cool to fix this upstream but we can also disabling parallel installing for now. To double check this, please try building ibus with cores 4 or 2 and see if it fails there, too.
