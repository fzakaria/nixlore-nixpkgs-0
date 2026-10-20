From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-oneapi-toolkit: drop fortify from device code
Date: Tue, 20 Oct 2026 21:49:32 +0000
Message-ID: <575156.r5592211549@nixpkgs.nixlore.dev>
In-Reply-To: <575156@nixpkgs.nixlore.dev>
References: <575156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575156#pullrequestreview-5592211549
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Oh nice! I remember just dropping the whole fortify hardening on another package, this is much more elegant though :>

Non-blocking, but it may be good to have a test for this that trips if `cc-wrapper` ever changes their logic regarding this

Reviewed-by: kilyanni <kilyanni@users.noreply.github.com>
