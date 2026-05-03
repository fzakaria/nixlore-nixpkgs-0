From: "av-gal" <av-gal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] autobrr: 1.76.0 -> 1.77.0
Date: Sun, 03 May 2026 18:41:14 +0000
Message-ID: <515547.c4366885900@nixpkgs.nixlore.dev>
In-Reply-To: <515547@nixpkgs.nixlore.dev>
References: <515547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515547#issuecomment-4366885900
X-GitHub-Login: av-gal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got it. I was under the impression that overriding `src` in an overlay would also override it in `autobrr-web` used in the main derivation, but after testing I can see that I was wrong (and you would also need to update the hash in `autobrr-web.pnpmDeps` anyway).

This looks fine to me.
