From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.markdown: loosen lua dependency to allow 5.4
Date: Tue, 04 Aug 2026 20:26:19 +0000
Message-ID: <547964.c5184227875@nixpkgs.nixlore.dev>
In-Reply-To: <547964@nixpkgs.nixlore.dev>
References: <547964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547964#issuecomment-5184227875
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I looked at an override which would remove markdown from the ldoc dependencies, but it felt wrong to me.

If we're ok with this for now until a proper fix, I can merge. 5.5 will still fail at eval time as this only loosens to allow 5.4.
