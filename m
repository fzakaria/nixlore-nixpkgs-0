From: "sudosubin" <sudosubin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pretendard: use installFonts
Date: Thu, 28 May 2026 02:34:18 +0000
Message-ID: <525009.r4377497576@nixpkgs.nixlore.dev>
In-Reply-To: <525009@nixpkgs.nixlore.dev>
References: <525009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525009#pullrequestreview-4377497576
X-GitHub-Login: sudosubin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- The typo in the PR title needs to be fixed. (`prestandard` -> `pretendard`)
- Previously, only OTF files were included, but with this change, TTF files will also be included. The side effects resulting from this are as follows:
  - Since OTF and TTF files share the same font family name, a competition for priority may occur between them. (This may be not a major issue)
  - Some TTF files include variable fonts; if variable fonts are used first, the font may appear to render slightly differently than before.

It is safer to include only OTF files, but it seems acceptable to merge this PR while being aware of these precautions.
