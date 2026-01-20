From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ci labels: clearly mark what branch should target prs with label:10.rebuild-nixos-tests
Date: Tue, 20 Jan 2026 23:14:39 +0000
Message-ID: <480560.c3775386159@nixpkgs.nixlore.dev>
In-Reply-To: <480560@nixpkgs.nixlore.dev>
References: <480560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480560#issuecomment-3775386159
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't see this issue until now! But I implemented something that should obviate the need for a label change, and is quite similar to what @irgolic had described with writing comments on PRs: #481205.

I would have concerns with pointing to staging-nixos specifically for the reason that wolfgangwalther mentioned. But, as the screenshots in that PR show, I mention it when it's appropriate.
