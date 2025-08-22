From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zig: 0.14.1 -> 0.15.1
Date: Fri, 22 Aug 2025 11:34:53 +0000
Message-ID: <435835.c3214056992@nixpkgs.nixlore.dev>
In-Reply-To: <435835@nixpkgs.nixlore.dev>
References: <435835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435835#issuecomment-3214056992
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Technically would normally need aliases added for the removed packages, but they’ve been broken for over a year so I think we can forgo it.

Your changes in `arocc` are incorrect; `mkPackage` does not get passed to `callPackage`, and it already handles pinning the `zig` for `package.nix`. The Zig version(s) are already pinned in `default.nix`. The changes can be dropped.
