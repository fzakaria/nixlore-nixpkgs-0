From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellModules.darcs: drop unused fgl
Date: Tue, 21 Jul 2026 23:12:02 +0000
Message-ID: <543351.c5040008926@nixpkgs.nixlore.dev>
In-Reply-To: <543351@nixpkgs.nixlore.dev>
References: <543351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543351#issuecomment-5040008926
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That has a slight performance overhead. For just 2 functions, I think this is fine—at least until the pipe operator is optimized & not an “experimental” feature.
