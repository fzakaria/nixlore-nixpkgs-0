From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodehun: fix build at 3.0.2
Date: Sun, 28 Sep 2025 10:34:05 +0000
Message-ID: <433937.c3342830584@nixpkgs.nixlore.dev>
In-Reply-To: <433937@nixpkgs.nixlore.dev>
References: <433937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433937#issuecomment-3342830584
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @reckenrode, I'm still looking for a reviewer for this, any chance you could take a look? 

The fix is a simple dependency removal, which produces a biggish patch to `package-lock.json`. I opened an upstream PR but it would be nice to get this fixed in the Nixpkgs in the meantime.
