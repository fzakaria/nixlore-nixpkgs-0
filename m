From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] morphe-desktop: init at 2.5.0
Date: Fri, 13 Nov 2026 17:21:34 +0000
Message-ID: <587727.r5895117749@nixpkgs.nixlore.dev>
In-Reply-To: <587727@nixpkgs.nixlore.dev>
References: <587727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587727#pullrequestreview-5895117749
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Apart from the suggested changes, it's also worth noting that the package downloads native code when it runs for the first time. Might be worth asking upstream in case that code can be bundled and bootstrap skipped in case the code is already on the classpath.
