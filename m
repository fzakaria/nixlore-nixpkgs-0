From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.kf5gpgmepp: drop
Date: Sat, 25 Oct 2025 18:52:06 +0000
Message-ID: <455601.c3447219767@nixpkgs.nixlore.dev>
In-Reply-To: <455601@nixpkgs.nixlore.dev>
References: <455601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455601#issuecomment-3447219767
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, yes. (On x86_64-linux, the path is /nix/store/15spfkzypaifiql0y7afppgcaxqvdrpd-gpgme-1.24.3/lib/libgpgmepp.so.) They may or may have not made some changes that may make it a non-drop-in replacement, but it's based on the same code.

The reason for the wording in the alias is because if #451898 is merged, it will no longer be bundled with gpgme, but rather broken out into https://dev.gnupg.org/source/gpgmepp/ (which is currently unpackaged).
