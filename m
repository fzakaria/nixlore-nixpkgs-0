From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lldb: fix regressions from strictDeps and __structuredAttrs; cleanup
Date: Sat, 05 Sep 2026 09:01:33 +0000
Message-ID: <560068.c5550750812@nixpkgs.nixlore.dev>
In-Reply-To: <560068@nixpkgs.nixlore.dev>
References: <560068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560068#issuecomment-5550750812
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies for the breakage and thanks for the fixes (and I like the extended install check in particular - I wish more packages had more extensive ones!)

I'm very much aware of the dangers of `optional`/`optionals`, but since most packages don't have conditional patches I must've skimmed over the patches too quickly :/
