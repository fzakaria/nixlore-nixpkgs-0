From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nixos-install-tools.passthru.tests.nixos-install-help
Date: Wed, 18 Feb 2026 21:34:14 +0000
Message-ID: <491791.c3923337445@nixpkgs.nixlore.dev>
In-Reply-To: <491791@nixpkgs.nixlore.dev>
References: <491791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/491791#issuecomment-3923337445
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `troff` error message was introduced in ac63d48eb174f4c176942351fa4714368c851853 with #241870.  I _suspect_ this is just a bad test, though, rather than a problem with either of those two changes.
