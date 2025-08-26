From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add better ways of handling/changing `nix` implementations
Date: Tue, 26 Aug 2025 00:44:23 +0000
Message-ID: <436936.c3222169326@nixpkgs.nixlore.dev>
In-Reply-To: <436936@nixpkgs.nixlore.dev>
References: <436936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/436936#issuecomment-3222169326
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of the complication is that given the different stability policies of Lix and CppNix, it's highly plausible (and partially true today in the form of nix path-info --json) that the CLIs will diverge over time, so it's very possible that this winds up being less of a question people want to answer in the future, but it's unlikely they'll ever be completely incompatible.
