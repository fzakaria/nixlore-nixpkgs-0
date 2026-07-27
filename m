From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wrappers: verify that capabilities strings are valid
Date: Mon, 27 Jul 2026 01:36:15 +0000
Message-ID: <502310.c5086445110@nixpkgs.nixlore.dev>
In-Reply-To: <502310@nixpkgs.nixlore.dev>
References: <502310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502310#issuecomment-5086445110
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is perhaps an odd scenario where the source does exist externally already (see the comment in the file), but is “locked-up” in an example in a manpage. Though: 1) there is already some fully-vendored pkgs in Nixpkgs and 2) this is likely to be extremely low maintenance given the small size and narrow purpose.

IMO this package should probably not be used for anything outside of the check, and I’m open to an idiomatic way to vendor it better to not expose it so.
