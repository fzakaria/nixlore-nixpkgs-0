From: "Parry-97" <Parry-97@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unsloth-desktop: add updateScript, fix runtime gaps; 0.1.804-beta -> 0.1.806-beta
Date: Thu, 10 Sep 2026 22:47:59 +0000
Message-ID: <560589.c5626468323@nixpkgs.nixlore.dev>
In-Reply-To: <560589@nixpkgs.nixlore.dev>
References: <560589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560589#issuecomment-5626468323
X-GitHub-Login: Parry-97
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oooooooooooh, I think you found it, i'm not exporting `GIO` modules in the build. I'll add `glib-networking` explicitly it in the targetPkgs and please let me know if it fixes things
