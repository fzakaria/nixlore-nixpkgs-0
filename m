From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frr: 10.5.3 -> 10.6.0
Date: Mon, 27 Apr 2026 10:25:54 +0000
Message-ID: <513968.r4180086176@nixpkgs.nixlore.dev>
In-Reply-To: <513968@nixpkgs.nixlore.dev>
References: <513968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513968#pullrequestreview-4180086176
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Are there any other reverse dependencies that do not build without zeromq? If yes, we should just disable the test(s) that fail because of zeromq.

Reviewed-by: nikstur <nikstur@users.noreply.github.com>
