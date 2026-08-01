From: "linusfri" <linusfri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eden: add wrapGAppsHook3 to nativeBuildInputs
Date: Sat, 01 Aug 2026 14:18:30 +0000
Message-ID: <547553.c5151814695@nixpkgs.nixlore.dev>
In-Reply-To: <547553@nixpkgs.nixlore.dev>
References: <547553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547553#issuecomment-5151814695
X-GitHub-Login: linusfri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @linusfri does this smaller PR also solve your problem from #541893?

Yep, this fixes it! Thank you @MatthewCroughan! I did not know you could just add wrapGAppsHook3 to nativeBuildInputs. Thought you had to do the preFixup phase also :)!
