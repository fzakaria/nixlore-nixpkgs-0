From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] auto-editor: 31.0.0 -> 31.6.0
Date: Tue, 25 Aug 2026 14:13:07 +0000
Message-ID: <553500.rc3853857139@nixpkgs.nixlore.dev>
In-Reply-To: <553500.rc3851663661@nixpkgs.nixlore.dev>
References: <553500@nixpkgs.nixlore.dev> <553500.rc3851663661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553500#discussion_r3853857139
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/auto-editor/package.nix b/pkgs/by-name/au/auto-editor/package.nix

You could add a comment about this packaging discrepancy in the derivation, like:
`Instead of 'lame', upstream uses an unpackaged fork called 'lamer'`

You don't have to do it but I think it's better to over-document than to potentially forget about it.
