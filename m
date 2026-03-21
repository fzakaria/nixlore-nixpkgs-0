From: "savtrip" <savtrip@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hugo: 0.155.3 -> 0.158.0
Date: Sat, 21 Mar 2026 14:33:51 +0000
Message-ID: <501531.c4103457922@nixpkgs.nixlore.dev>
In-Reply-To: <501531@nixpkgs.nixlore.dev>
References: <501531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501531#issuecomment-4103457922
X-GitHub-Login: savtrip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I fixed the issues locally that I commented on above, I will raise another pull request. This will ensure we don't have to keep adding ignores in every time they add a new test that relies on git. I will leave the other test in because I checked the hugo source code and even they say it's a flakey test (see comment in package).
