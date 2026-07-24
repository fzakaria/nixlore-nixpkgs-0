From: "kenis0225" <kenis0225@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode: 1.129.1 fails to build on aarch64-darwin (ripgrep path moved to node_modules.asar.unpacked)
Date: Fri, 24 Jul 2026 02:24:04 +0000
Message-ID: <543690.c5065533373@nixpkgs.nixlore.dev>
In-Reply-To: <543690@nixpkgs.nixlore.dev>
References: <543690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/543690#issuecomment-5065533373
X-GitHub-Login: kenis0225
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yep — the fix (#543899) is already on `master`, but it hasn't reached the `nixpkgs-unstable` channel yet. You can track progress here: https://nixpk.gs/pr-tracker.html?pr=543899

So if you're following `nixpkgs-unstable`, just wait until that channel updates, then `nix flake update` / rebuild again.
