From: "jfroche" <jfroche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentelemetry-cpp: 1.28.0 -> 1.29.0, opentelemetry-proto: 1.10.0 -> 1.11.0
Date: Mon, 28 Sep 2026 16:58:34 +0000
Message-ID: <564717.r5342008921@nixpkgs.nixlore.dev>
In-Reply-To: <564717@nixpkgs.nixlore.dev>
References: <564717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564717#pullrequestreview-5342008921
X-GitHub-Login: jfroche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

All good. 

I just realized that we can remove `pkgs/by-name/op/opentelemetry-cpp/0001-Disable-tests-requiring-network-access.patch` if we set a mutex/lock on the tests using a specific port (they currently fail because we run them in parallel) using `RESOURCE_LOCK`.

I can also do this on a follow up MR.

Reviewed-by: jfroche <jfroche@users.noreply.github.com>
