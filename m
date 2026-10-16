From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] moonshine: modernize package
Date: Fri, 16 Oct 2026 12:17:15 +0000
Message-ID: <560431.r5547547372@nixpkgs.nixlore.dev>
In-Reply-To: <560431@nixpkgs.nixlore.dev>
References: <560431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560431#pullrequestreview-5547547372
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I am not happy with this PR and going to block it in the current form.
It changes a lot of things, just for the sake of changing or makes things worse. Sharing UIDs is also not a great ID in general and IMO worse then re-using the same user.

What problems does the current module have? What do we want to solve in this PR? I would rather focus on individual issues and solve them commit by commit instead of changing things because the LLM wanted to change a lot of things.
