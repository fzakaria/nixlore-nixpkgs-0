From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ATLauncher: networking is completely broken
Date: Fri, 06 Nov 2026 07:44:08 +0000
Message-ID: <536972.c6679898058@nixpkgs.nixlore.dev>
In-Reply-To: <536972@nixpkgs.nixlore.dev>
References: <536972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536972#issuecomment-6679898058
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, thanks for putting up the report!

If going into nixpkgs, this should be paired with an `updateScript` that updates this hash along with a version bump. That'll make it much less brittle.

I've asked upstream if they think it's reasonable to patch this, or some change can be made to allowlist Nix hashes (unlikely).
