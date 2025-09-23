From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration-ng: Enable full LTO for release profile
Date: Tue, 23 Sep 2025 10:04:40 +0000
Message-ID: <445322.r3257186146@nixpkgs.nixlore.dev>
In-Reply-To: <445322@nixpkgs.nixlore.dev>
References: <445322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445322#pullrequestreview-3257186146
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why are we doing this at all? Is there any real world, measurable performance problem this solves? This triples the build time and I would be surprised if we see any benefits.
