From: "mrtnvgr" <mrtnvgr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audibleplanets: init at 1.2.3a
Date: Tue, 16 Dec 2025 10:06:06 +0000
Message-ID: <471030.c3659750602@nixpkgs.nixlore.dev>
In-Reply-To: <471030@nixpkgs.nixlore.dev>
References: <471030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471030#issuecomment-3659750602
X-GitHub-Login: mrtnvgr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, perhaps it would be a good idea having an assertion somewhere to check that at least one between `buildStandalone`, `buildVST3` or `buildLV2` is `true`.

Not building any of the actual plugin targets may be useful for development to check if the dsp code compiles 🤔
