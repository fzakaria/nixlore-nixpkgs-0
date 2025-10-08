From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mgba: fix cmake 4 for mgba
Date: Wed, 08 Oct 2025 17:49:15 +0000
Message-ID: <449851.r3315904336@nixpkgs.nixlore.dev>
In-Reply-To: <449851@nixpkgs.nixlore.dev>
References: <449851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449851#pullrequestreview-3315904336
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you drop the bump to an unstable commit and only keep the `cmakeFlags` addition?

Also, please squash your commits so you are only left with one. It should be named something like `mgba: fix build with cmake4`.
