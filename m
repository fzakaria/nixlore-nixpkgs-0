From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlroots: move libinput to propagatedBuildInputs
Date: Mon, 09 Feb 2026 09:31:46 +0000
Message-ID: <487880.rc2781575779@nixpkgs.nixlore.dev>
In-Reply-To: <487880.patch.a2d3b8091b61@nixpkgs.nixlore.dev>
References: <487880@nixpkgs.nixlore.dev> <487880.patch.a2d3b8091b61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487880#discussion_r2781575779
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wlroots/default.nix b/pkgs/development/libraries/wlroots/default.nix

I'm sorry to be so nitpicky, but it'd be so much nicer to put the comment next to the propagated build input, and not the list of propagated inputs as a whole. Also, it is a simple enough subject to explain it in words without a link.
```suggestion
      propagatedBuildInputs = [
        # The headers of wlroots #include <libinput.h>, and consumers of `wlroots` need not add it explicitly, hence we propagate it.
        libinput
```
