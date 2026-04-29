From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jetbrains.jdk: 21.0.9-1163.86 -> 25.0.2-b329.72
Date: Wed, 29 Apr 2026 20:09:59 +0000
Message-ID: <485812.c4347176194@nixpkgs.nixlore.dev>
In-Reply-To: <485812@nixpkgs.nixlore.dev>
References: <485812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485812#issuecomment-4347176194
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR breaks one package. This is non-optimal, but it doesn't help delaying this much further and breaking even more packages.

The breaking change restriction in the Nixpkgs release schedule is there to prevent large scale broken fallouts primarly and to stabilize the release and also that consumers can prepare for the update. In this sense this here is acceptable.
