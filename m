From: "alexma233" <alexma233@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] composia: init at 0.4.0
Date: Wed, 13 May 2026 09:32:01 +0000
Message-ID: <515061.rc3233050824@nixpkgs.nixlore.dev>
In-Reply-To: <515061.rc3231670887@nixpkgs.nixlore.dev>
References: <515061@nixpkgs.nixlore.dev> <515061.rc3231670887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515061#discussion_r3233050824
X-GitHub-Login: alexma233
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix

> Please sign at minimum the commit adding yourself as maintainer with the specified key. (Or alternatively you may remove the key entirely.)

The commit adding myself as maintainer is already signed with a signing subkey of the key listed in `maintainer-list.nix`.

My understanding is that this should satisfy the requirement, since the signing subkey is bound to the specified primary key. If you specifically require the exact primary key fingerprint to appear as the signing key, I can either re-sign/amend the commit accordingly or remove the key entry.
