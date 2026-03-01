From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] katawa-shoujo-re-engineered: compile rpy files in the build phase
Date: Sun, 01 Mar 2026 21:55:35 +0000
Message-ID: <490290.c3981111749@nixpkgs.nixlore.dev>
In-Reply-To: <490290@nixpkgs.nixlore.dev>
References: <490290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490290#issuecomment-3981111749
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/renpy/renpy/issues/6934
i actually managed to bisect by running ks:re from a local checkout and smartly choosing commits to try
d96d13a36394c75d27f674c8de61497e0502f30a is the culprit (#393386)
