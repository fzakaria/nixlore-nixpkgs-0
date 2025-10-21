From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] h3, h3_3: fix build with cmake4
Date: Tue, 21 Oct 2025 13:16:34 +0000
Message-ID: <454194.c3426595109@nixpkgs.nixlore.dev>
In-Reply-To: <454194@nixpkgs.nixlore.dev>
References: <454194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454194#issuecomment-3426595109
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like `timezonefinder` needs an update to fix that error:
https://github.com/jannikmi/timezonefinder/commit/0875d69fdaca4f0e125a6988d39474457f11874d
I guess this PR is fine and those errors can be fixed in a separate PR?
