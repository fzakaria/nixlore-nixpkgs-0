From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake-checker: 0.2.11 -> 0.2.13
Date: Thu, 25 Jun 2026 11:52:56 +0000
Message-ID: <525396.c4798916616@nixpkgs.nixlore.dev>
In-Reply-To: <525396@nixpkgs.nixlore.dev>
References: <525396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525396#issuecomment-4798916616
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think, backporting to almost-EOL-25.11 is not worth it.

It was already successfully backported to the `release-25.11` branch in #529870. Also, it is worth it to backport `flake-checker` updates to branches that are almost EOL. If we didn’t backport this update to the `release-25.11`, then the version of `flake-checker` that’s in the `release-25.11` branch wouldn’t know that NixOS 25.11 is deprecated. Users who want `flake-checker` to give them an error them when the version of NixOS that they are using gets deprecated would never get that error.
