From: "hesprs" <hesprs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bun: 1.4.2 -> 1.4.4
Date: Sun, 25 Oct 2026 05:55:35 +0000
Message-ID: <577354.c6394133012@nixpkgs.nixlore.dev>
In-Reply-To: <577354@nixpkgs.nixlore.dev>
References: <577354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577354#issuecomment-6394133012
X-GitHub-Login: hesprs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tried to do it locally on my computer but it OOMed in the middle of the process

@baptiste0928 When I was doing #556047, I used [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) to run the review in GitHub action runners. The correct FOD hashes should be shown inside the action run logs, so that you can retrieve that directly without running all those things locally.

Each `nixpkgs-review-gha` takes 4+ hours for Bun even on GitHub runners by the way.
