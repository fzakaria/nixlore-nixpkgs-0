From: "karaolidis" <karaolidis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telepresence: remove
Date: Fri, 22 Aug 2025 06:35:35 +0000
Message-ID: <435787.c3213215840@nixpkgs.nixlore.dev>
In-Reply-To: <435787@nixpkgs.nixlore.dev>
References: <435787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435787#issuecomment-3213215840
X-GitHub-Login: karaolidis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

V1 is indeed deprecated, but as far as I know, some people - including myself - still use it because of licensing changes in V2.

However, you are probably correct that it should not be maintained by nixpkgs, and it should probably be the responsibility of whoever still wants to use it to make a custom derivation?

In any case, would it be a good idea to also rename telepresence2 to telepresence after a grace period?
