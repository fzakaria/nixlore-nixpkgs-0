From: "lveneris" <lveneris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] helium: init at 0.20.3
Date: Fri, 30 Oct 2026 20:30:00 +0000
Message-ID: <498572.c6532833048@nixpkgs.nixlore.dev>
In-Reply-To: <498572@nixpkgs.nixlore.dev>
References: <498572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498572#issuecomment-6532833048
X-GitHub-Login: lveneris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gvolpe sorry for the delay. it seems to me that if helium intentionally prunes the typescript segments, it doesn't need those directories and the relevant patch (`third_party/typescript/linux-amd64/3pp/patches/typescript_native_preview.patch`) should not be applied to it, rather than restoring the patch? i could of course be wrong, but i'd like to get this right.

cc @dumbmoron, you may be able to provide more information on this
