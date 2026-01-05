From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildPython*: extend overrideStdenvCompat to fixed-point arguments
Date: Mon, 05 Jan 2026 19:58:11 +0000
Message-ID: <477208.rc2662645238@nixpkgs.nixlore.dev>
In-Reply-To: <477208.rc2662549036@nixpkgs.nixlore.dev>
References: <477208@nixpkgs.nixlore.dev> <477208.rc2662549036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477208#discussion_r2662645238
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix

> Should the changes here not also be applied to `python2/mk-python-derivation.nix`? Even if it is allegedly EOL, we still need to keep the stdenv warning consistent, right?

Fortunately, `python2/mk-python-derivation.nix` does not take the `stdenv` argument, and therefore doesn't need the compatibility layer.
