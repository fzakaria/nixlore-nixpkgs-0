From: "irgolic" <irgolic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.httplib2: use cacert bundle instead of vendored CA file
Date: Thu, 22 Oct 2026 12:00:25 +0000
Message-ID: <577080.c6340209404@nixpkgs.nixlore.dev>
In-Reply-To: <577080@nixpkgs.nixlore.dev>
References: <577080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577080#issuecomment-6340209404
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've moved the postPatch to postFixup. As such this PR **no longer patches the wheel;** that will need a separate fix.
