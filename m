From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecryptfs: drop
Date: Wed, 14 Jan 2026 14:20:39 +0000
Message-ID: <479934.c3749786782@nixpkgs.nixlore.dev>
In-Reply-To: <479934@nixpkgs.nixlore.dev>
References: <479934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479934#issuecomment-3749786782
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I worry this might leave some users with unmountable homes but I guess the beauty of NixOS is it's easy to reboot on the previous OS version to recover your files and migrate them to `fscrypt` or whatever. Anyway, LGTM.

Also, the PR adds evaluation errors that should warn them prior to that state of unmountable homes.
