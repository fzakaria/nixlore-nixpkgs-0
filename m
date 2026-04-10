From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] minimal-bootstrap: Prepare late-stage packages for cross-compilation
Date: Fri, 10 Apr 2026 12:31:40 +0000
Message-ID: <507836.r4089586815@nixpkgs.nixlore.dev>
In-Reply-To: <507836@nixpkgs.nixlore.dev>
References: <507836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507836#pullrequestreview-4089586815
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did not test this but my gues it that hardcoding `/nix/store` in the scripts would break usage of none default store locations.
