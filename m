From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: use nixpkgs Chromium for browser previews
Date: Sat, 28 Nov 2026 00:15:51 +0000
Message-ID: <582335.c7230775966@nixpkgs.nixlore.dev>
In-Reply-To: <582335@nixpkgs.nixlore.dev>
References: <582335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582335#issuecomment-7230775966
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261128001551.xSwHuEZocd7QT6V2v0d_tNnvTCIDSe1Ly6Yn8ksGpm0@z>

Think I prefer this approach vs the other pr, but I'd agree with @merrkry 

that gets us shipping the same as upstream, basically. (though release cadence could be a negative vs shipping whole chromium, see #585789 )

I'd prefer not to use chromium when considering https://github.com/NixOS/nixpkgs/pull/555814 , as shipping headless would be feasible in the -cli version, but shipping chromium would lose ~all of the upside (not shipping electron)
