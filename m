From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Firefox: 156.0.1 -> 157.0; 153.3.0esr -> 153.4.0esr; drop 140esr
Date: Mon, 28 Sep 2026 21:26:24 +0000
Message-ID: <567873.c5878986593@nixpkgs.nixlore.dev>
In-Reply-To: <567873@nixpkgs.nixlore.dev>
References: <567873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567873#issuecomment-5878986593
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt Did you test zotero with the new Firefox version? I bet just the building breaks already. If it compiles, did you open it? Is the GUI working as intended?
As anecdote, we just had an [issue](https://github.com/NixOS/nixpkgs/issues/561292) because of a behavioral change between 140.14 and 140.15.

If you want to generally drop version 140, we have to keep a private version of it for zotero until upstream adds compatibility for the next ESR version.
