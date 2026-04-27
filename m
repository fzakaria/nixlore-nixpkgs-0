From: "StarGate01" <StarGate01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lpac, easylpac: fix Darwin build
Date: Mon, 27 Apr 2026 09:04:23 +0000
Message-ID: <513669.c4325626630@nixpkgs.nixlore.dev>
In-Reply-To: <513669@nixpkgs.nixlore.dev>
References: <513669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513669#issuecomment-4325626630
X-GitHub-Login: StarGate01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have a Mac to test with - I suppose since OSX is missing libmbim and libqmi support, only USB PC/SC readers can be used? Anyway, once you update the PR to include the now-merged 0.8.0.3 EasyLPAC this all seems good.
