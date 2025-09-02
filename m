From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.sentence-transformers: disable hanging tests on darwin
Date: Tue, 02 Sep 2025 21:09:36 +0000
Message-ID: <436357.c3246797109@nixpkgs.nixlore.dev>
In-Reply-To: <436357@nixpkgs.nixlore.dev>
References: <436357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436357#issuecomment-3246797109
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> re: the test failing on x86_64-darwin, Hydra runs aarch64-darwin machines and they use AOT compilation to convert Intel code to Arm before execution. This adversely affects build and test times.

i'm not quite sure how to read this. Is this the reason the test is disabled, or is this a test failure you're seeing locally for the current PR? The x86_64-darwin CI runner has not run yet
