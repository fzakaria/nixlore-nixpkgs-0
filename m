From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyquaternion: fix build
Date: Sat, 09 May 2026 09:38:25 +0000
Message-ID: <517058.r4257523080@nixpkgs.nixlore.dev>
In-Reply-To: <517058@nixpkgs.nixlore.dev>
References: <517058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517058#pullrequestreview-4257523080
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- Diff LGTM
- Relevant numpy 2.4 change: https://numpy.org/devdocs/release/2.4.0-notes.html#raise-typeerror-on-attempt-to-convert-array-with-ndim-0-to-scalar
  - Nit: Maybe comment or rename the patch to reflect that it fixes a numpy 2.4 incompatibility?
- Verified that all of `python3{13,14}Packages.pyquaternion` build

Thanks!

Reviewed-by: thunze <thunze@users.noreply.github.com>
