From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.plotly: disable Darwin test that needs osascript
Date: Wed, 29 Oct 2025 22:59:49 +0000
Message-ID: <455368.c3464758498@nixpkgs.nixlore.dev>
In-Reply-To: <455368@nixpkgs.nixlore.dev>
References: <455368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455368#issuecomment-3464758498
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh good point I guess I should just say "build the package" or similar in this case, but obviously disabling the test could not really change the outcome unless there was something  bizarre like a coverage requirement associated with the `checkPhase`.
