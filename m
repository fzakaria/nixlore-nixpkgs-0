From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/github-script/merge: disallow committers from using merge bot
Date: Mon, 24 Nov 2025 09:51:55 +0000
Message-ID: <464170.r3499362808@nixpkgs.nixlore.dev>
In-Reply-To: <464170@nixpkgs.nixlore.dev>
References: <464170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464170#pullrequestreview-3499362808
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not convinced we actually want this. It'd be inconsistent because it'd allow using the merge-bot when the label is not set, which immediately brings up the question which *other* cases there are for the merge-bot which are not reflected in the label?

The label's purpose is not to track activity or inactivity of maintainers - it's to signal when the merge-bot can be used and to advertise the bot's capabilities.
