From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages: {withPackage,rocq-core} should use coq from the scope
Date: Wed, 09 Sep 2026 05:04:27 +0000
Message-ID: <561336.rc3964824908@nixpkgs.nixlore.dev>
In-Reply-To: <561336.patch.3d94f6a0f305@nixpkgs.nixlore.dev>
References: <561336@nixpkgs.nixlore.dev> <561336.patch.3d94f6a0f305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561336#discussion_r3964824908
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/coq-packages.nix b/pkgs/top-level/coq-packages.nix

What about this other reference to `coq` defining the `rocq-core` attribute: do you think this should also be `self.coq`?
