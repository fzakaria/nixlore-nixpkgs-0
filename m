From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode: 1.129.1 fails to build on aarch64-darwin (ripgrep path moved to node_modules.asar.unpacked)
Date: Thu, 23 Jul 2026 22:06:54 +0000
Message-ID: <543690.c5064009944@nixpkgs.nixlore.dev>
In-Reply-To: <543690@nixpkgs.nixlore.dev>
References: <543690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/543690#issuecomment-5064009944
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah that shows that you're on nix-darwin/nix-darwin@d5bd9cd77aea4c0a8f49e7fd85545671a208ed15 but doesn't say which Nixpkgs commit you're on. To see that, you can run this command:

```sh
darwin-version --nixpkgs-revision
```

But if you're tracking `nixpkgs-unstable` as you say, then you don't have fix yet. Again see the tracker I linked earlier: https://nixpk.gs/pr-tracker.html?pr=543899

Figuring out which Nixpkgs commit you're on is a bit off-topic for this thread though, so if you have any more followup questions, feel free to DM me on Discord.
