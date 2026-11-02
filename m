From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] various: fix builds and unbreak on darwin
Date: Mon, 02 Nov 2026 17:01:43 +0000
Message-ID: <581583.c6583148125@nixpkgs.nixlore.dev>
In-Reply-To: <581583@nixpkgs.nixlore.dev>
References: <581583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581583#issuecomment-6583148125
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've personally marked hundreds of long-failing packages as broken, and while some might be working now due to tooling or dependency changes, others might just be flaky. Also, for the ones where tests are being disabled, we need to guarantee they actually work, which is something I'd like to check.

Yes, and now we need a tracking bug to fix that. Packages build then they break due to some dependency changing. That means they need investigation and fixing, not disabling *en masse*.

Your "long-failing packages" went through several updates, which generally means they were building at the time of update. But if you only look for failures in Hydra, it can look like they never build.
