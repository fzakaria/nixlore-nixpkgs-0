From: "sepointon" <sepointon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite: enable limit-on-update/delete
Date: Thu, 26 Mar 2026 17:18:12 +0000
Message-ID: <437519.c4136764944@nixpkgs.nixlore.dev>
In-Reply-To: <437519@nixpkgs.nixlore.dev>
References: <437519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437519#issuecomment-4136764944
X-GitHub-Login: sepointon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Circling back now to this and seeing if I can't get it merged. Rebased on staging and verified that it works at the CLI.

Happily, https://github.com/NixOS/nixpkgs/commit/a3987ff32852e6747c6e8a763a56a4ffd3a9f0e2 has already implemented one part of this, viz moving from the amalgamation to the original source, so now it's just a matter of twiddling the flag in the correct place.

@FliegendeWurst - I am going to be slightly cheeky and ping you and ask for a review, please, because I see you looked at another extension-enabling PR a few weeks ago.
