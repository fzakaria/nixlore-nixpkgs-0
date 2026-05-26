From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Stop using `assertMsg`, `throwIf`, `warnIf`, etc in core functions
Date: Tue, 26 May 2026 19:15:53 +0000
Message-ID: <523851.c4547772331@nixpkgs.nixlore.dev>
In-Reply-To: <523851@nixpkgs.nixlore.dev>
References: <523851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/523851#issuecomment-4547772331
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then `assertMsg` is a shared enemy of ours 🤝 

If find it abhorrent because it uses two potential throwing mechanisms, and repeats the word `assert` to add insult to injury.
`throwIf` might not be fast but at least it's conceptually simple.

I support removing these calls from `lib` and other hot paths.

(e.g. `pkgs.formats` maybe?  probably mostly `lib` is where it matters - fyi, not a blocker)
