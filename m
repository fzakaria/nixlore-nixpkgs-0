From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libstrophe: use patch from upstream
Date: Thu, 12 Feb 2026 02:01:30 +0000
Message-ID: <487580.r3788374234@nixpkgs.nixlore.dev>
In-Reply-To: <487580@nixpkgs.nixlore.dev>
References: <487580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487580#pullrequestreview-3788374234
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we replace the vendored patch with `fetchpatch2`?  I'm not sure if we want to update to latest commit just fix building.
