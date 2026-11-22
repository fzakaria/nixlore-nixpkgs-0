From: "SeTSeR" <SeTSeR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.wgpu: 0.32.0 -> 0.33.0, python3Packages.rendercanvas: 2.7.2 -> 3.0.0
Date: Sun, 22 Nov 2026 19:41:44 +0000
Message-ID: <586942.r6014088434@nixpkgs.nixlore.dev>
In-Reply-To: <586942@nixpkgs.nixlore.dev>
References: <586942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586942#pullrequestreview-6014088434
X-GitHub-Login: SeTSeR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One of `rendercanvas` tests is failing on `aarch64-linux`, probably we should either fix it or disable it on this platform. It seems there are no issues in upstream on this.
