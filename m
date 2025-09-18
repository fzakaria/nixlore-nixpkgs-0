From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.locust: fix locust and locust.webui builds
Date: Thu, 18 Sep 2025 17:34:16 +0000
Message-ID: <441374.c3308727040@nixpkgs.nixlore.dev>
In-Reply-To: <441374@nixpkgs.nixlore.dev>
References: <441374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441374#issuecomment-3308727040
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@amerocu I agree with your reasoning above. However, just reverting the removal of the preBuild hook did not work, so I have had to rework it slightly. The files look like they are in the correct place now based on an inspection of the output. I would appreciate if you could confirm if it works for you now.
