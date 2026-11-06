From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ikill: drop
Date: Fri, 06 Nov 2026 15:48:26 +0000
Message-ID: <584052.c6688958390@nixpkgs.nixlore.dev>
In-Reply-To: <584052@nixpkgs.nixlore.dev>
References: <584052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584052#issuecomment-6688958390
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, removing now might be a breaking change for users of this package in 26.11. We should wait until 27.05, but perhaps add a `knownVulnerabilities` for the fact it's unmaintained upstream?
