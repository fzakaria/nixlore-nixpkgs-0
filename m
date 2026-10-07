From: "TheSunCat" <TheSunCat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nheko: unusably slow scrolling
Date: Wed, 07 Oct 2026 10:59:58 +0000
Message-ID: <570910.c6036497678@nixpkgs.nixlore.dev>
In-Reply-To: <570910@nixpkgs.nixlore.dev>
References: <570910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570910#issuecomment-6036497678
X-GitHub-Login: TheSunCat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I did run nheko patched like this for a while. Unfortunately nheko's build time makes OS rebuilds take significantly longer (especially on weaker machines), hence I would love to have this in the binary cache. Without this patch, nheko is close to unusable with high-resolution scrollwheels, at least on Linux. It should indeed be a subpackage, as breaking the darwin build would suck (does the issue occur on darwin as well?).

While I agree that the workaround sucks, the issue has sat in the issue tracker for two years now and no other fix is known. I also agree that the issue should be resolved in Qt6 upstream (though I'm unaware whether an issue is being tracked in Qt6). However, in the meantime it would be really good to be able to use nheko again!
