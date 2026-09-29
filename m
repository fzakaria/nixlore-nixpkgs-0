From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] treewide: make use of `lib.licenses.mkLicense`
Date: Tue, 29 Sep 2026 13:36:37 +0000
Message-ID: <568021.r5353371073@nixpkgs.nixlore.dev>
In-Reply-To: <568021@nixpkgs.nixlore.dev>
References: <568021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568021#pullrequestreview-5353371073
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Fixed 3 typos:
  - Commit message for the `evilwm` change (`evilvm` → `evilwm`)
  - Commit message for the `nafees` change (`nofees` → `nafees`)
  - `meta.license.shortName` of `harmonoid` (`polyFrormStrict100` → `polyFormStrict100`)
- Verified that all modified `meta.licenses` values eval on `x86_64-linux` and that their eval diff looks reasonable
- Verified that the new `shortName`s do not clash with existing licenses in `lib.licenses`

Reviewed-by: thunze <thunze@users.noreply.github.com>
