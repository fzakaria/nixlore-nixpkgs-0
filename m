From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Reverted] First-class GitHub team reviews
Date: Tue, 28 Oct 2025 09:41:10 +0000
Message-ID: <456341.c3455498476@nixpkgs.nixlore.dev>
In-Reply-To: <456341@nixpkgs.nixlore.dev>
References: <456341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456341#issuecomment-3455498476
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> the policy states
> 
> > New CI features need to be introduced in JavaScript, not Bash.
> 
> This is for all intents and purposes not a new CI feature. All the scripts in the PR exist already and are just extended and refactored. I don't mind writing new JS, but I do mind rewriting working bash in JS.

The discussion in https://github.com/NixOS/nixpkgs/pull/453985#discussion_r2450270242 explicitly mentioned such a case, so yes "significantly expanding scope of an existing bash script" is considered a feature. Now, I have not looked at the actual changes here at all, the timing alone was reason enough for a revert. But at first glance they looked like a significant review effort, which was another big reason against introducing new bash code given in https://github.com/NixOS/nixpkgs/pull/453985#issuecomment-3426629233.

I certainly don't want to push rewriting the reviewer scripts in JavaScript onto you. I have that on my list, and will do it as part of a new feature I have in mind. But this might not play with your timeline.

Edit: To be clear - I suggest you re-open the existing PR right now, because I assume we can discuss details about the actual logic, the nix code etc., all without even looking at the bash code right now. This might not mean we immediately merge, but we will certainly be able to progress this topic further.
