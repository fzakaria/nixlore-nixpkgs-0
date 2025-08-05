From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixos-containers: actually eliminate costs if no containers are used
Date: Tue, 05 Aug 2025 08:41:42 +0000
Message-ID: <427001.c3154128719@nixpkgs.nixlore.dev>
In-Reply-To: <427001@nixpkgs.nixlore.dev>
References: <427001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427001#issuecomment-3154128719
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilazy i just added the assertion you mentioned, but i feel like its a bit heavy to eval for an assertion. (keeping it in a separate commit for now in case changes are requested)

One edgecase this has is if someone defines their own service to handle `container@foo`.
