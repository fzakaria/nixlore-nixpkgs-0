From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] platformio: fix deselected test paths
Date: Tue, 29 Jul 2025 07:15:50 +0000
Message-ID: <429157.c3131023601@nixpkgs.nixlore.dev>
In-Reply-To: <429157@nixpkgs.nixlore.dev>
References: <429157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429157#issuecomment-3131023601
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ShamrockLee it broke because of the commit [6248978](https://github.com/NixOS/nixpkgs/commit/624897829bf52e44f4d1277200357e2ae7244a55)

Sorry for making the mistake and changing the semantics.

> is there maybe similar errors in other packages?

I implemented every change in #424782 manually.  Searching with the keyword "map" across the diff of PR #424782, it seems that similar mistake didn't occur to other packages.
