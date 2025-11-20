From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.clangd: init
Date: Thu, 20 Nov 2025 19:34:45 +0000
Message-ID: <463394.c3559719354@nixpkgs.nixlore.dev>
In-Reply-To: <463394@nixpkgs.nixlore.dev>
References: <463394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463394#issuecomment-3559719354
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are passthru tests visible anywhere obvious?

I thiiink they are not automatically propagated anywhere, so adding an explicit entry to `all-tests.nix` is still a good idea - I'll take a look at that over the weekend!
