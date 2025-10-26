From: "dlovell" <dlovell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `dockerTools.buildImage`: unexpected behavior of `Env` values for multi-layer images
Date: Sun, 26 Oct 2025 12:18:14 +0000
Message-ID: <455641.c3448469198@nixpkgs.nixlore.dev>
In-Reply-To: <455641@nixpkgs.nixlore.dev>
References: <455641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455641#issuecomment-3448469198
X-GitHub-Login: dlovell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thinking about this again, its possible that the behavior i'm observing is the expected docker behavior (though that would be surprising to me)

i'll see if i can elicit this behavior with Dockerfiles
