From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Request: nixos/security-ca-rollover
Date: Sat, 05 Dec 2026 13:03:04 +0000
Message-ID: <597847.c7438427913@nixpkgs.nixlore.dev>
In-Reply-To: <597847@nixpkgs.nixlore.dev>
References: <597847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/597847#issuecomment-7438427913
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, the whole point is that your malloc issue is reproducible. That generation will always have that issue, and future generations which include the fix to that issue won't. System updates may contain issues but the solution to that is to expand the NixOS test infrastructure, not make our updates fragmented and complex by introducing timers to update specific system components.
