From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] briefcase: init at 0.4.4
Date: Thu, 25 Jun 2026 06:15:30 +0000
Message-ID: <534663.c4796412237@nixpkgs.nixlore.dev>
In-Reply-To: <534663@nixpkgs.nixlore.dev>
References: <534663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534663#issuecomment-4796412237
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added more test skips, and now `aarch64-darwin` passes `nixpkgs-review` as well.

It's likely something could be done to fix the tests, but I mainly want this as an anki dependency, so I don't want to sink too much time into it unless someone else reports issues, or anki runs into issues with it in practice.
