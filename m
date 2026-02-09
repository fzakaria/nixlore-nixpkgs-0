From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abc-verifier, yosys, openroad: use external abc-verifier
Date: Mon, 09 Feb 2026 22:45:20 +0000
Message-ID: <487363.c3874265416@nixpkgs.nixlore.dev>
In-Reply-To: <487363@nixpkgs.nixlore.dev>
References: <487363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487363#issuecomment-3874265416
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I agree it is annoying, but hardware synthesis tools are the kind of tools where you want to minimize risk for users. We should rely on the version the developers want unless they think otherwise, IMO.

If you are really adamant that your hardware works you could also go the acl2 way, include the hardware and test it. This way each commit breaking it would be found by a nix-review.
