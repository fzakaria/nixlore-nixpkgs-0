From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "fetchurl, fetchgitlab: fix curlOpts extension"
Date: Mon, 15 Dec 2025 22:53:23 +0000
Message-ID: <470831.c3657940740@nixpkgs.nixlore.dev>
In-Reply-To: <470831@nixpkgs.nixlore.dev>
References: <470831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470831#issuecomment-3657940740
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I still think the bash code should attempt to _handle_ it being an array if we still permit it to be passed as a list. If the bash code doesn't handle it being an array, then the warning ought to be a throw.

Let's settle that in PR #471172.
