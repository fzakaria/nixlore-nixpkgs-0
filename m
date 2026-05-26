From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchgit: non-deterministic builds
Date: Tue, 26 May 2026 12:06:25 +0000
Message-ID: <524215.c4543957089@nixpkgs.nixlore.dev>
In-Reply-To: <524215@nixpkgs.nixlore.dev>
References: <524215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/524215#issuecomment-4543957089
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yup, adding `maintenance.auto = false` to the `gitConfig` in my test seems to get things working reliably again.
