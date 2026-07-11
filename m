From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: update earthgman keys
Date: Sat, 11 Jul 2026 20:44:29 +0000
Message-ID: <540818.r4678731155@nixpkgs.nixlore.dev>
In-Reply-To: <540818@nixpkgs.nixlore.dev>
References: <540818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540818#pullrequestreview-4678731155
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

1. Imported key using `curl https://github.com/earthgman.gpg | gpg --import`
2. Verified goog signature of commit using:
```
% git log --show-signature
 commit 1fbdc5f87189a47cbea23b650beec80de5cefd9e (HEAD -> pr/540818)
 gpg: Signature made Sat 11 Jul 20:12:25 2026 CEST
  gpg:                using EDDSA key A06C1E7246267B4CEE16CC2E486231CDBCE3AA32
  gpg: Good signature from "EarthGman (Main key) <EarthGman@REDACTED>" [unknown]
  gpg: WARNING: This key is not certified with a trusted signature!
  gpg:          There is no indication that the signature belongs to the owner.
  Primary key fingerprint: A06C 1E72 4626 7B4C EE16  CC2E 4862 31CD BCE3 AA32
```
See also https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md#individual-maintainer-list

Reviewed-by: afh <afh@users.noreply.github.com>
