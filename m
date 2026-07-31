From: "Sanne" <Sanne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] incus-spawn: 0.2.15 -> 0.2.18
Date: Fri, 31 Jul 2026 07:55:07 +0000
Message-ID: <547576.c5140646139@nixpkgs.nixlore.dev>
In-Reply-To: <547576@nixpkgs.nixlore.dev>
References: <547576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547576#issuecomment-5140646139
X-GitHub-Login: Sanne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @thunze , thanks understood.
I'm trying to release this with an automated workflow - not sure how to do this in in a safe way.

I'd prefer to avoid using a "classic" personal token of my own account as that has a very wide security scope, and the github options to constrain scopes are only applicable to one own's respositories - so I can't use one of those to send a PR here.

I had chosen to use the account of my "bot" assistant precisely because its permissions are much more restrictive - precisly to improve security of workflows. I also believe it better reflects the nature of flagging this process as an automated workflow, for sake of transparency.

I'll try to figure out an alternative; if you have existing guidelines or suggestions they'd be welcome as I feel stuck.
