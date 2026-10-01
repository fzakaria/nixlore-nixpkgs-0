From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Simplify and document team creation
Date: Thu, 01 Oct 2026 22:14:34 +0000
Message-ID: <569160.c5941719417@nixpkgs.nixlore.dev>
In-Reply-To: <569160@nixpkgs.nixlore.dev>
References: <569160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569160#issuecomment-5941719417
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unsure how much we can simplify the flow; the main blocker is granting the team permissions on the Nixpkgs repo (e.g. via being a child of `nixpkgs-maintainers`). Open to ideas, though.

We can certainly _document_ the process better, though. To me [`maintainers/README.md`](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) feels like the most natural place to document things related to `maintainers/github-teams.json`.
