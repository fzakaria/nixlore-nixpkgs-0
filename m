From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pixinsight: rewrite
Date: Thu, 15 Jan 2026 13:48:02 +0000
Message-ID: <480103.c3754954230@nixpkgs.nixlore.dev>
In-Reply-To: <480103@nixpkgs.nixlore.dev>
References: <480103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480103#issuecomment-3754954230
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you very much @kulczwoj , that's an impressive change. I totally see the advantage of having an auto-updatable version deployed to the home. From my perspective, not having auto-updates is also an advantage and I would actually like my programs not to modify themselves. It would be great if we could keep a version around, that maintains that behaviour and is read-only. Otherwise the PixInsight related changes look good to me.

For the tensorflow-bin issue, it would be great if we could have another reviewer. There was a reason the binary distribution has been removed (https://github.com/NixOS/nixpkgs/pull/192879) and I'm not sure whether re-introduction of that will be accepted. @SuperSandro2000 and @mweinelt , you did this PR in the past, could you please give your opinion?
