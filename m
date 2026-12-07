From: "TheLimifiedLime" <TheLimifiedLime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] betaflight-configurator: 10.10.0 -> 2026.6.2
Date: Mon, 07 Dec 2026 19:02:13 +0000
Message-ID: <587469.c7492992671@nixpkgs.nixlore.dev>
In-Reply-To: <587469@nixpkgs.nixlore.dev>
References: <587469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587469#issuecomment-7492992671
X-GitHub-Login: TheLimifiedLime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Increased the test timeout to 30s as it seems some tests can run a bit long depending on resources and they get timed out. 

Upstream also did seem to move to `betaflight/betaflight-app` from `betaflight/betaflight-configurator` (along with a new version) at some point while this PR was open but I think that would likely be better off as a separate PR with all the new changes there.
