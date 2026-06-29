From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libr3: migrate to pcre2 and modernize
Date: Mon, 29 Jun 2026 06:01:54 +0000
Message-ID: <526145.c4829431637@nixpkgs.nixlore.dev>
In-Reply-To: <526145@nixpkgs.nixlore.dev>
References: <526145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526145#issuecomment-4829431637
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have seen something like this before... This is a shot on the dark, but does it work if you add `-ffat-lto-objects` C flag?
Some builds first create a static library object and then build against that, and our LTO can interfere with that. Maybe worth a try, though i'd need more logs to say confidently whether this is the same thing.
