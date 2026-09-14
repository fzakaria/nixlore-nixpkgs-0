From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ofxclient: drop
Date: Mon, 14 Sep 2026 15:13:17 +0000
Message-ID: <436948.r5199451631@nixpkgs.nixlore.dev>
In-Reply-To: <436948@nixpkgs.nixlore.dev>
References: <436948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436948#pullrequestreview-5199451631
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

commit ordering is wonky, dropping ofxclient first means there is a state in between that doesn't eval, which seems easily avoidable by just flipping the two commits around
