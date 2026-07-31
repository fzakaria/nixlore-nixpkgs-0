From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: read test script from store instead of env var
Date: Fri, 31 Jul 2026 17:51:33 +0000
Message-ID: <544299.r4830940339@nixpkgs.nixlore.dev>
In-Reply-To: <544299@nixpkgs.nixlore.dev>
References: <544299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544299#pullrequestreview-4830940339
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I don't think there's much potential for breakage since the attribute `driver.testScript` still exists and the variable inside the builder has no exposure.

Reviewed-by: Ma27 <Ma27@users.noreply.github.com>
