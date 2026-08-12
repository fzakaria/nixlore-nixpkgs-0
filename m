From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.flask-dramatiq: 0.6.0 -> 0.8.0; python3Packages.periodiq: 0.13.0 -> 0.14.0; fittrackee: 0.11.2 -> 1.3.4
Date: Wed, 12 Aug 2026 17:30:15 +0000
Message-ID: <551300.c5270194227@nixpkgs.nixlore.dev>
In-Reply-To: <551300@nixpkgs.nixlore.dev>
References: <551300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551300#issuecomment-5270194227
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think given the age of [0.11.2](https://github.com/SamR1/FitTrackee/releases/tag/v0.11.2) (Aug 2025) the breaking changes and the required bumps to flask-dramatiq and periodiq I'd lean towards just marking it insecure in 26.05.

1. It's easy for people who the security issue doesn't apply to to accept it as insecure and not run into the breaking changes.
2. They will know about the security vuln when they update their nixpkgs sha because it won't run until they accept it.
3. I'm nervous updating periodiq and flask-dramatiq might impact someone's existing workflow.
