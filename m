From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dos2unix: 7.5.5 -> 7.5.6
Date: Sun, 27 Sep 2026 03:57:44 +0000
Message-ID: <528086.c5852453169@nixpkgs.nixlore.dev>
In-Reply-To: <528086@nixpkgs.nixlore.dev>
References: <528086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528086#issuecomment-5852453169
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems that `__strictDeps` breaks macOS builds that depend on `libintl.h`. See solution for Git in #560503.
