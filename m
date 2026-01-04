From: "Danl2620" <Danl2620@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracy: 0.11.1 -> {0.11.1, 0.12.2, 0.13.1}
Date: Sun, 04 Jan 2026 04:44:08 +0000
Message-ID: <476455.c3707640798@nixpkgs.nixlore.dev>
In-Reply-To: <476455@nixpkgs.nixlore.dev>
References: <476455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476455#issuecomment-3707640798
X-GitHub-Login: Danl2620
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd suggest it probably makes sense to get 0.12.2 out via #428369 since that is ready to go. This PR could then do some additional work on adding outputs along with the version split and cover any other refactors desired.

Agreed. I think a rough plan would be:

1. Merge #428369.
2. Merge this PR.
3. (optionally) create another PR that adds the `dev` outputs.
4. Add a flake to the tracy repository directly that packages the server and client (which is something I'm working on) to make this process simpler for the flake workflow.
