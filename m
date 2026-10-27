From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-pkgs: improve reproducibility
Date: Tue, 27 Oct 2026 09:57:37 +0000
Message-ID: <579573.c6438826343@nixpkgs.nixlore.dev>
In-Reply-To: <579573@nixpkgs.nixlore.dev>
References: <579573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579573#issuecomment-6438826343
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally, this would use `SOURCE_DATE_EPOCH`. That makes it way less trivial though. See https://reproducible-builds.org/docs/source-date-epoch/#go
