From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] pcre: drop
Date: Thu, 29 Oct 2026 00:32:30 +0000
Message-ID: <578893.c6484483787@nixpkgs.nixlore.dev>
In-Reply-To: <578893@nixpkgs.nixlore.dev>
References: <578893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578893#issuecomment-6484483787
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`haskellPackages.regex-pcre-builtin` includes an even older bundled version of the same unmaintained library and should probably dropped too. 😢

The upgrade path for Haskell users of `regex-pcre` and `regex-pcre-builtin` seems to be `regex-pcre2`, with just a few renames (e.g. `Text.Regex.PCRE` → `Text.Regex.PCRE2`, `compUTF8` → `compUTF`, `execBlank` → `matchBlank`).
