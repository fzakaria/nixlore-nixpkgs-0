From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pgbackrest: 2.55.1 -> 2.56.0
Date: Wed, 17 Sep 2025 18:59:40 +0000
Message-ID: <443717.c3304208435@nixpkgs.nixlore.dev>
In-Reply-To: <443717@nixpkgs.nixlore.dev>
References: <443717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443717#issuecomment-3304208435
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That makes sense!

I can confirm that after changing the path to `/tmp/postgresql`, the tests now pass successfully.

I have pushed the change and will now proceed with running the remaining tests and `nixpkgs-review`.
