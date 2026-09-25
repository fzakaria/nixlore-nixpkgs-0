From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.buildstream-plugins: add per-plugin optional-dependencies
Date: Fri, 25 Sep 2026 17:13:18 +0000
Message-ID: <566852.c5836431918@nixpkgs.nixlore.dev>
In-Reply-To: <566852@nixpkgs.nixlore.dev>
References: <566852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566852#issuecomment-5836431918
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR was flagged with `7.unmaintained`, but it only touches `buildstream-plugins`, which already declares `maintainers = with lib.maintainers; [ shymega ];` in its `meta` block. The label doesn't reflect the current state of the code, so I removed it rather than pushing a no-op change.
