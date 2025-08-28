From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.sentence-transformers: disable hanging tests on darwin
Date: Thu, 28 Aug 2025 01:18:16 +0000
Message-ID: <436357.c3230816835@nixpkgs.nixlore.dev>
In-Reply-To: <436357@nixpkgs.nixlore.dev>
References: <436357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436357#issuecomment-3230816835
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

re: the test failing on x86_64-darwin, Hydra runs aarch64-darwin machines and they use AOT compilation to convert Intel code to Arm before execution. This adversely affects build and test times.
