From: "fengmk2" <fengmk2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vite-plus: init at 1.1.0
Date: Fri, 16 Oct 2026 02:01:47 +0000
Message-ID: <533925.c6206349924@nixpkgs.nixlore.dev>
In-Reply-To: <533925@nixpkgs.nixlore.dev>
References: <533925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533925#issuecomment-6206349924
X-GitHub-Login: fengmk2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@louwers Skipped the tests that depend on the network.

I did not change the compilation parameters, because they affect the final runtime performance. If compilation still feels too slow later on, we can look into whether to adjust them.
