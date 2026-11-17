From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] upbound: 0.40.3 -> 0.56.0, upbound-main: 0.41.0-0.rc.0.152.g4da0ccab -> 0.57.0-9-g82577d52
Date: Tue, 17 Nov 2026 06:30:21 +0000
Message-ID: <585961.c6940654289@nixpkgs.nixlore.dev>
In-Reply-To: <585961@nixpkgs.nixlore.dev>
References: <585961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585961#issuecomment-6940654289
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@sempiternal-aurora That makes sense. However, `upbound-main` does not build on main today because the version is not available, so that needs to be updated, and both archive layouts will need to be handled. I'll update the PR accordingly, and then push this change after release.
