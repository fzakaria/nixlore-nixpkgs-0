From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.ws-butler: avoid `fetchFromSavannah`
Date: Thu, 08 Jan 2026 08:01:47 +0000
Message-ID: <477666.r3638223220@nixpkgs.nixlore.dev>
In-Reply-To: <477666@nixpkgs.nixlore.dev>
References: <477666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477666#pullrequestreview-3638223220
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I guess this also merits an entry in the breaking changes Discourse thread. What are your opinions?

I think adding an alias which `throw`s should be enough.

> It wouldn't be good to remove fetchFromSavannah here, this is something handled in a separate PR for organization.

I think removing fetchFromSavannah in this PR isn't a big deal, it is acceptable.  Of course, doing it in another PR is better.
