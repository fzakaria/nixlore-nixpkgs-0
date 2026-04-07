From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] calibre-web: fix build by relaxing wand dependency
Date: Tue, 07 Apr 2026 13:37:04 +0000
Message-ID: <507614.r4068485657@nixpkgs.nixlore.dev>
In-Reply-To: <507614@nixpkgs.nixlore.dev>
References: <507614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507614#pullrequestreview-4068485657
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The `wand` update was backported, so we also need to backport the relaxation for calibre-web. Tested build and NixOS tests for this backport on x86_64-linux.

Reviewed-by: niklaskorz <niklaskorz@users.noreply.github.com>
