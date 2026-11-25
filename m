From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nitrotpm-tools: 1.1.2 -> 2.0.0
Date: Wed, 25 Nov 2026 21:01:11 +0000
Message-ID: <589920.r6064923853@nixpkgs.nixlore.dev>
In-Reply-To: <589920@nixpkgs.nixlore.dev>
References: <589920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589920#pullrequestreview-6064923853
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's off by default as it was a breaking change in systemd but since 261 it has https://github.com/NixOS/nixpkgs/pull/542672

nitrotpm-tools does not seem to support this separator measurement yet. 

Not a blocker but just wanted to note
