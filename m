From: "mikedlr" <mikedlr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd/firefox: NixOS is bad at handling various memory overload situations; should be fixed in firefox, systemd and maybe other browsers; upstream bugs apply.
Date: Thu, 21 Aug 2025 14:53:08 +0000
Message-ID: <435587.c3210941714@nixpkgs.nixlore.dev>
In-Reply-To: <435587@nixpkgs.nixlore.dev>
References: <435587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/435587#issuecomment-3210941714
X-GitHub-Login: mikedlr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt that never actually seems to happen. The system either kills something semi random - eventually killing one of the big firefox tabs and getting free again or it just remains locked up indefinitely. 

I think the second thing happens when a whole bunch of processes start having some kind of timeouts and need to reload / retry / recheck things. That especially includes web browser tabs where I've found that switching to a text console, watching what's going on with atop and killing heavy cpu/memory/io processes can fix things.
