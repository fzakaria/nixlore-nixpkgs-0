From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodehun: fix build at 3.0.2
Date: Tue, 19 Aug 2025 00:28:55 +0000
Message-ID: <433937.c3198811158@nixpkgs.nixlore.dev>
In-Reply-To: <433937@nixpkgs.nixlore.dev>
References: <433937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433937#issuecomment-3198811158
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I think I fixed it by just removing the dependency on `nodemon`, which is what brings in `fsevents`. This dependency is only needed for interactive development.
