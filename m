From: "ShadowRZ" <ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] keepass: 2.60 -> 2.61.1; remove gtk2
Date: Tue, 28 Jul 2026 14:16:10 +0000
Message-ID: <546595.c5105305581@nixpkgs.nixlore.dev>
In-Reply-To: <546595@nixpkgs.nixlore.dev>
References: <546595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546595#issuecomment-5105305581
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Oh, we can remove gtk altogether then?

Yes, just remove gtk2 altogether, Mono doesn't even load `libgtk-3.so`.
