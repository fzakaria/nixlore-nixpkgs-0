From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] monotone, fetchmtn: drop
Date: Sat, 25 Jul 2026 21:48:04 +0000
Message-ID: <545610.c5080712812@nixpkgs.nixlore.dev>
In-Reply-To: <545610@nixpkgs.nixlore.dev>
References: <545610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545610#issuecomment-5080712812
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, first of all 12 years is also false. There is even a Botan3 compat update from an upstream developer, which I haven't yet got around to including.

And on the one hand, this is a tool useful for access to archived data, on the other hand, there is not much choice in DVCS passing the basic durability expectations under power-loss conditions (git fails it hard on filesystems in mainline kernel now, as opposed to the more robust old-time version of ext3), so while I support removing monotone support from ikiwiki and dropping fetchmtn as no longer used, I object to removal of monotone proper.

Now that it is fully summer break (the first day of fully summer break here; hopefully the foirest fires nearby will not become my problem) I guess I can look into replacing PCRE version (unlike Botan, auditing for problematic and non-problematic parts of the library seems harder than just updating the calls)
