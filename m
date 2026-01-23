From: "Merikei" <Merikei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inskape-extensions.applytransforms: disable failing test
Date: Fri, 23 Jan 2026 16:51:39 +0000
Message-ID: <483091.c3791226446@nixpkgs.nixlore.dev>
In-Reply-To: <483091@nixpkgs.nixlore.dev>
References: <483091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483091#issuecomment-3791226446
X-GitHub-Login: Merikei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for this quick fix!

I've also noticed there's also an updated version of inkscape-applytransforms (`0.pre+unstable=2024-12-19`)
edit: see https://github.com/Klowner/inkscape-applytransforms/commits/master/
This fix is still needed for it though.

I'll open a PR for the version update if this is merged without it, though happy for you to include it here.
the other changes are
`rev = "979f98dfe199d25ceecff68a86684b941e703e18";`
`hash = "sha256-vRhNsHx5QkJPQgeToh4GRKD7EpMwLnN8QhrAP0WWTjU=";`

And looks like inkex will get this working again in future but that hasn't been released yet
https://gitlab.com/inkscape/extensions/-/merge_requests/712
