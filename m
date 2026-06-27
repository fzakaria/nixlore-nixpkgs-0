From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blesh: update and patch build helper shebangs
Date: Sat, 27 Jun 2026 11:07:14 +0000
Message-ID: <535972.c4817011338@nixpkgs.nixlore.dev>
In-Reply-To: <535972@nixpkgs.nixlore.dev>
References: <535972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535972#issuecomment-4817011338
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we need to backport this? 🤔

For stable branches: no. The devel3 version currently on stable is not affected.

For nixpkgs commits after the switch to building blesh from source: yes, if such a backport/rebuild is possible. The cached Linux build outputs for the affected blesh revision are unusable.
