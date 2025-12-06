From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: androidenv: composeAndroidPackages fails to build when platformVersions set to latest
Date: Sat, 06 Dec 2025 20:59:41 +0000
Message-ID: <468525.c3621115923@nixpkgs.nixlore.dev>
In-Reply-To: <468525@nixpkgs.nixlore.dev>
References: <468525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/468525#issuecomment-3621115923
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's clear that we can't rely on the latest integer-version to get the "latest" anymore here, and also can't rely on "I want the 5 latest android platforms" exactly as we did, without making the logic more complicated. (Technically it's now a group-by major version, select the greatest version for "latest").

Very annoying and I don't see an easy way to solve it.
