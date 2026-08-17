From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffcut: init at 2.0
Date: Mon, 17 Aug 2026 17:30:35 +0000
Message-ID: <553568.r4952897183@nixpkgs.nixlore.dev>
In-Reply-To: <553568@nixpkgs.nixlore.dev>
References: <553568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553568#pullrequestreview-4952897183
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi Devan, I left a couple comments, and I also have a couple questions.  Do you think that this package has decent adoption?  The source format make gauging the maturity and popularity of this project difficult, but a couple of rules of thumb to consider when adding new packages can be found in [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#quick-start-to-adding-a-package):
>Is the package ready for general use? We don't want to include projects that are too immature or are going to be abandoned immediately. In case of doubt, check with upstream.
...
How realistic is it that it will be used by other people? It's good that nixpkgs caters to various niches, but if it's a niche of 5 people it's probably too small. A good estimate is checking upstream issues and pull requests, or other software repositories.

The associated [GUI tool](https://github.com/wschreyer/ffcut) doesn't seem wildly popular, but that's not to say this one isn't.  If you think it does have wider use, let me know.  Another thing that isn't ideal for Nix packaging is the nature of the source URL, which could easily break reproducibility with any small updates (see the associated comment for elaboration).
