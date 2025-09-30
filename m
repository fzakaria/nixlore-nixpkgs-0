From: "teutat3s" <teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [25.05] trillium-{desktop,server}: 0.93.0 -> 0.99.0, aliases: add trillium-next-*
Date: Tue, 30 Sep 2025 13:24:36 +0000
Message-ID: <447469.c3352148920@nixpkgs.nixlore.dev>
In-Reply-To: <447469@nixpkgs.nixlore.dev>
References: <447469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447469#issuecomment-3352148920
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the past electron security was considered important enough to allow backporting breaking changes. If preferred by maintainers, we can keep the old package with `electron_35` and let people opt in to install the old, potentially insecure package version after https://github.com/NixOS/nixpkgs/pull/445467 has been merged.
