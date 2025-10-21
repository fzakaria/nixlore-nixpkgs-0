From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Minimal: have reference to bootstrap-tools (which should not) when store path containing dot `.`
Date: Tue, 21 Oct 2025 13:25:40 +0000
Message-ID: <454199.c3426645267@nixpkgs.nixlore.dev>
In-Reply-To: <454199@nixpkgs.nixlore.dev>
References: <454199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454199#issuecomment-3426645267
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wild guess: that seems like there's some `removeReferences` in the nix expression that is somehow not getting processed in your second test case.
