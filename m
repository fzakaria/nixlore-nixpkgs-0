From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Reverted] First-class GitHub team reviews
Date: Tue, 28 Oct 2025 08:53:54 +0000
Message-ID: <456341.c3455269098@nixpkgs.nixlore.dev>
In-Reply-To: <456341@nixpkgs.nixlore.dev>
References: <456341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456341#issuecomment-3455269098
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should encourage quick merges, but yeah 4 hours is perhaps a bit too quick :P

But @wolfgangwalther, the policy states

> New CI features need to be introduced in JavaScript, not Bash.

This is for all intents and purposes not a new CI feature. All the scripts in the PR exist already and are just extended and refactored. I don't mind writing new JS, but I do mind rewriting working bash in JS.
