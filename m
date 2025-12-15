From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audibleplanets: init at 1.2.3a
Date: Mon, 15 Dec 2025 16:39:58 +0000
Message-ID: <471030.r3579078385@nixpkgs.nixlore.dev>
In-Reply-To: <471030@nixpkgs.nixlore.dev>
References: <471030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471030#pullrequestreview-3579078385
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, perhaps it would be a good idea having an assertion somewhere to check that at least one between `buildStandalone`, `buildVST3` or `buildLV2` is `true`.

Double check everything I wrote, I may be wrong, I haven't tested it. Just wanted to leave a few comments.
