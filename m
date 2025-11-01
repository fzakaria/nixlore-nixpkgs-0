From: "panchoh" <panchoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages: revert throw
Date: Sat, 01 Nov 2025 18:47:31 +0000
Message-ID: <457521.rc2483848307@nixpkgs.nixlore.dev>
In-Reply-To: <457521.rc2483821830@nixpkgs.nixlore.dev>
References: <457521@nixpkgs.nixlore.dev> <457521.rc2483821830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457521#discussion_r2483848307
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

If `emacsPackages` gets removed from search.nixos.org, this means that users won’t be able to use search.nixos.org to locate Emacs packages at all, or that they will be exposed differently, maybe with an alternate prefix, or no prefix at all?

(I would think that, as a user, being able to locate Emacs packages at search.nixos.org is desirable, to say the least).
