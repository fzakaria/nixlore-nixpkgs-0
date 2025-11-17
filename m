From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mmengine: don't test coverage
Date: Mon, 17 Nov 2025 18:19:35 +0000
Message-ID: <462382.c3543283069@nixpkgs.nixlore.dev>
In-Reply-To: <462382@nixpkgs.nixlore.dev>
References: <462382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462382#issuecomment-3543283069
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The approvals are nice but does it make sense to merge without the package actually building?

Are the segfaults here or in a dependency (e.g. `pyarrow` on Darwin, where we're awaiting a fix in staging-next)
