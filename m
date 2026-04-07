From: "username-generic" <username-generic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flightcore: init at 3.2.2
Date: Tue, 07 Apr 2026 21:01:39 +0000
Message-ID: <506992.c4202182969@nixpkgs.nixlore.dev>
In-Reply-To: <506992@nixpkgs.nixlore.dev>
References: <506992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506992#issuecomment-4202182969
X-GitHub-Login: username-generic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see that one of the automated checks was cancelled due to a vulnerable package error, but no such thing comes up with my local builds. I can't find `glob` anywhere in the project, so it might just be some deep-rooted dependency.

I'm guessing it would be a good idea to ask upstream to bump their dependencies before getting this package merged, so I'll draft the PR for now, and go do that.
