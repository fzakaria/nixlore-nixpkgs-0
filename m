From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anytype: retry bun install on flaky tarball downloads
Date: Fri, 07 Aug 2026 07:34:18 +0000
Message-ID: <549854.rc3734180091@nixpkgs.nixlore.dev>
In-Reply-To: <549854.patch.9756d579fa30@nixpkgs.nixlore.dev>
References: <549854@nixpkgs.nixlore.dev> <549854.patch.9756d579fa30@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549854#discussion_r3734180091
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anytype/package.nix b/pkgs/by-name/an/anytype/package.nix

Looks good. Could you also add links to the upstream issues for future reference? Or a link to this PR since it contains the explanation (and the upstream links)?

I would also add `TMPFIX` or something similar here, since this is a workaround for an upstream issue, and it would not make sense to keep it around once upstream implements the retries feature.
