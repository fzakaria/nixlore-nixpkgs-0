From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildPython*: extend overrideStdenvCompat to fixed-point arguments
Date: Fri, 09 Jan 2026 10:35:12 +0000
Message-ID: <477208.r3643307480@nixpkgs.nixlore.dev>
In-Reply-To: <477208@nixpkgs.nixlore.dev>
References: <477208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477208#pullrequestreview-3643307480
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested this locally against #477760, and `tests.eval` built successfully. Admittedly, the test coverage for stdenv overrides isn't _extensive_, but it does provide a sanity check 😁
