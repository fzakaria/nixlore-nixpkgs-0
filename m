From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] replaceVarsWith: enable strictDeps, enable structuredAttrs
Date: Mon, 24 Aug 2026 19:01:57 +0000
Message-ID: <552709.rc3846574996@nixpkgs.nixlore.dev>
In-Reply-To: <552709.rc3840056957@nixpkgs.nixlore.dev>
References: <552709@nixpkgs.nixlore.dev> <552709.rc3840056957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552709#discussion_r3846574996
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/replace-vars/replace-vars-with.nix b/pkgs/build-support/replace-vars/replace-vars-with.nix

IIUC, `replaceVarsWith` will throw if the user passes an attribute that's already in `forcedAttrs`. (Such behaviour is pretty uncommon I would say.)

What if someone has `replaceVarsWith { __structuredAttrs = true; }` in their codebase?
