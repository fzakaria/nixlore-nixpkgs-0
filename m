From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sage: rename python package from sagelib to sagemath
Date: Mon, 27 Jul 2026 12:17:28 +0000
Message-ID: <545640.rc3656983289@nixpkgs.nixlore.dev>
In-Reply-To: <545640.rc3654445038@nixpkgs.nixlore.dev>
References: <545640@nixpkgs.nixlore.dev> <545640.rc3654445038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545640#discussion_r3656983289
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sage/sagelib.nix b/pkgs/by-name/sa/sage/sagelib.nix

Thanks for the feedback! I agree, but we haven't done the rename yet because we're still thinking about whether we want to adopt "sagemath" or "sagelib" as the final name. This is being discussed in https://github.com/NixOS/nixpkgs/issues/545171. We'll adopt a consistent approach in a few days.

(Note that this doesn't get exposed in top-level `pkgs`, so hopefully taking a few days to decide is OK.)
