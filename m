From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] treewide: xorg namespace cleanup
Date: Mon, 12 Jan 2026 14:14:15 +0000
Message-ID: <478832.c3738763340@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832#issuecomment-3738763340
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 478832`
Commit: `6b8c4d333e02abf836789dfa98d9eee1f0cdfb1c`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- nixpkgs-manual

---

Error logs: `x86_64-linux`

nixpkgs-manual
<pre>        $ redirects add-content &lt;identifier&gt; &lt;path&gt;
    often:
        $ redirects add-content &lt;identifier&gt; index.html

    Moved existing content to a different output path?
        $ redirects move-content &lt;identifier&gt; &lt;path&gt;

    Renamed existing identifiers?
        $ redirects rename-identifier &lt;old-identifier&gt; &lt;new-identifier&gt;

    Removed content? Redirect to alternatives or relevant release notes.
        $ redirects remove-and-redirect &lt;identifier&gt; &lt;target-identifier&gt;

    NOTE: Run the right nix-shell to make this command available.
        Nixpkgs:
        $ nix-shell doc
        NixOS:
        $ nix-shell nixos/doc/manual

NOTE: If your build passes locally and you see this message in CI, you probably need a rebase.</pre>
