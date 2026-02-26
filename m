From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octavePackages.image: 2.18.1 -> 2.18.2
Date: Thu, 26 Feb 2026 03:16:55 +0000
Message-ID: <491992.c3963715701@nixpkgs.nixlore.dev>
In-Reply-To: <491992@nixpkgs.nixlore.dev>
References: <491992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491992#issuecomment-3963715701
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Skipping the tests will be hard, since the tests may change from release to release. It's easier for us to just add the missing dependencies to the test environment. See #494226, @NickCao.
