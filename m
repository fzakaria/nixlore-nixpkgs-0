From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] treewide: remove `disabled = pythonOlder` where it's matching only removed Python
Date: Tue, 12 Aug 2025 23:22:31 +0000
Message-ID: <426616.c3181419222@nixpkgs.nixlore.dev>
In-Reply-To: <426616@nixpkgs.nixlore.dev>
References: <426616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426616#issuecomment-3181419222
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, we want structural clean-up. However, I think everything beyond a single atomic commit per operation (remove obsolete pythonOlder, replace negated pythonOlder) would be too noisy.

And given that this is an operation we need to repeat, I think creating a script for the complete workflow would be the way to go.
