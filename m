From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-nextest: Avoid usdt on macos entirely
Date: Mon, 27 Oct 2025 17:32:10 +0000
Message-ID: <456256.c3452515819@nixpkgs.nixlore.dev>
In-Reply-To: <456256@nixpkgs.nixlore.dev>
References: <456256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456256#issuecomment-3452515819
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

its specifically a nixpkgs on darwin on aarch64 difference compared to upstream that is using the default macos environment. My patch is only required because the macros opting-in to usdt are too coarse grained, don't take into account nixpkgs vs normal macos. Not sure how to best fix it upstream so figured patching it out is the best option for now.
