From: "mlyxshi" <mlyxshi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] helix-unwrapped: init at 25.07.1
Date: Tue, 10 Mar 2026 10:35:05 +0000
Message-ID: <496253.c4030371193@nixpkgs.nixlore.dev>
In-Reply-To: <496253@nixpkgs.nixlore.dev>
References: <496253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496253#issuecomment-4030371193
X-GitHub-Login: mlyxshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto
Thank you very much for the suggestions.
I feel that the implementation of the override API/design is not well designed enough.

My current Nix language level is not sufficient to implement the design you and RossSmyth have in mind. Because of that, I removed the override-API related code to keep this PR simpler and more focused.

I just wanted to demonstrate that there is at least a working approach, even though I’m not sure how to design it properly yet.

The override API/design could be implemented in a follow-up PR.
