From: "schrobingus" <schrobingus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openrct2: support darwin, add schrobingus as maintainer
Date: Thu, 13 Aug 2026 09:36:57 +0000
Message-ID: <551264.c5278603740@nixpkgs.nixlore.dev>
In-Reply-To: <551264@nixpkgs.nixlore.dev>
References: <551264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551264#issuecomment-5278603740
X-GitHub-Login: schrobingus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I'm going to move over the current `installPhase` block to `postInstall` again later on today, since it's less risky and won't result in a blank phase script on Linux.
