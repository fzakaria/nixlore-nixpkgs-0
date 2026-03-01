From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] jadx: 1.5.0 -> 1.5.3
Date: Sun, 01 Mar 2026 12:38:36 +0000
Message-ID: <495299.c3979885230@nixpkgs.nixlore.dev>
In-Reply-To: <495299@nixpkgs.nixlore.dev>
References: <495299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495299#issuecomment-3979885230
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`jadx` currently builds on darwin, so this is a regression.
I tried to build it on two different machines, both with and without `sandbox` enabled.
