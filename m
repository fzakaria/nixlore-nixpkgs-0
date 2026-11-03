From: "ceedubs" <ceedubs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] romm: fix import error
Date: Tue, 03 Nov 2026 01:08:53 +0000
Message-ID: <580640.r5745708229@nixpkgs.nixlore.dev>
In-Reply-To: <580640@nixpkgs.nixlore.dev>
References: <580640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580640#pullrequestreview-5745708229
X-GitHub-Login: ceedubs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my config I ended up addressing this with an override and it could be because of a difference on my end, but I also had to add the `colorama` and `defusedxml` packages to get romm to work.
