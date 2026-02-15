From: "kitsunoff" <kitsunoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] talm: init at 0.22.1
Date: Sun, 15 Feb 2026 11:22:30 +0000
Message-ID: <488273.c3904249246@nixpkgs.nixlore.dev>
In-Reply-To: <488273@nixpkgs.nixlore.dev>
References: <488273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488273#issuecomment-3904249246
X-GitHub-Login: kitsunoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed the failing `TestRenderWithDNS` test by adding `checkFlags = [ "-skip=^TestRenderWithDNS$" ];` - this test requires network access which is not available in the sandbox environment.

@liberodark could you please re-run the review? Thanks!
