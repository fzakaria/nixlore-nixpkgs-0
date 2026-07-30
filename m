From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/README: explain better why to use a `passthru.updateScript`
Date: Thu, 30 Jul 2026 19:16:18 +0000
Message-ID: <545903.rc3685568574@nixpkgs.nixlore.dev>
In-Reply-To: <545903.patch.9ac8839b3b44@nixpkgs.nixlore.dev>
References: <545903@nixpkgs.nixlore.dev> <545903.patch.9ac8839b3b44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545903#discussion_r3685568574
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/README.md b/pkgs/README.md

I find it quite difficult to review this PR.  I guess part of it is because it includes non-related diff, such as `pkgs/README: modernize passthru.updateScript Nix examples`, re-organization and this:

```diff
-Update scripts are to be invoked by the [automatic package update script](../maintainers/scripts/update.nix).
+Update scripts can be invoked by:

+- The [automatic package update script](../maintainers/scripts/update.nix).
+- `nixpkgs-update` iterating Nixpkgs continuously.
+- [`nix-update`](https://github.com/Mic92/nix-update) when used with the `--use-update-script` flag.
```

It is important to revert the encouragement of not adding an updateScript introduced in #502056.  So I am willing to review that.

However, currently my time for other changes is limited and it would be much appreciated if I do not have to review other changes.  Thanks.
