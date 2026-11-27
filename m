From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] common-updater/update-source-version: split an error case
Date: Fri, 27 Nov 2026 00:33:56 +0000
Message-ID: <593910.c7206566286@nixpkgs.nixlore.dev>
In-Reply-To: <593910@nixpkgs.nixlore.dev>
References: <593910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593910#issuecomment-7206566286
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, escaping the hash does change it, there is in fact a `+` in the temporary sha256 hash!

Comparing escaped with unescaped is (semantically) a type error. Comparing escaped hashes is possible but why in the world when originals are there.
