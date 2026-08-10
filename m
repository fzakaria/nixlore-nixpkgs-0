From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openrct2: support darwin, add schrobingus as maintainer
Date: Mon, 10 Aug 2026 21:30:58 +0000
Message-ID: <551264.r4901115081@nixpkgs.nixlore.dev>
In-Reply-To: <551264@nixpkgs.nixlore.dev>
References: <551264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551264#pullrequestreview-4901115081
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for you contribution!

Please ensure you've followed the [AI contribution policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#transparency) by appending an `Assisted-By:` trailer in your commit if you used an LLM.

Aside from that, is it intentional for the data to be unpacked twice? On macOS the `postUnpack` stage will unzip the assets twice. Is that required? If not we'll want to consolidate that a bit.

Please consider adding yourself as a maintainer as I cannot test Darwin and cannot make non-trivial changes to this chunk of code if Darwin builds break in the future.
