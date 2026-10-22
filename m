From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cdktn-cli: Prune deps before installation
Date: Thu, 22 Oct 2026 20:52:07 +0000
Message-ID: <576669.c6351049267@nixpkgs.nixlore.dev>
In-Reply-To: <576669@nixpkgs.nixlore.dev>
References: <576669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576669#issuecomment-6351049267
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This looks good, but I won't be able to test it till next week. Have you tested it against actual cloud resources, or did you just test the help/version messages?

Just the help/version messages, since I don't have infra to test this against. Though, it should not cause any problems since it only deletes devDependencies(which should not be depended on at runtime, obviously)
