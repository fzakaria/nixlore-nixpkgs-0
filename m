From: "jgopel" <jgopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafanaPlugins: fix update script writing wrong zipHash
Date: Mon, 12 Oct 2026 14:53:23 +0000
Message-ID: <572162.c6126725476@nixpkgs.nixlore.dev>
In-Reply-To: <572162@nixpkgs.nixlore.dev>
References: <572162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572162#issuecomment-6126725476
X-GitHub-Login: jgopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok great - I opened a separate PR with the immediate fix at https://github.com/NixOS/nixpkgs/pull/573224.

I fell down the rabbit hole on the infrastructure here over the weekend trying to come up with a proposal for how to fix this more comprehensively, and I've reached a point where I'm not sure I understand the initial suggestion. I think what you were saying in your initial suggestion is that Ryan should run, open a PR with the result, and then a failure in the CI on that PR should indicate that the update script is broken. I believe this approach is impossible because I believe that Ryan won't open a PR for anything that doesn't build.

I'm sure I've misunderstood or overlooked something here - I'm not trying to disagree with your suggestion, but rather to explain how I'm reaching my conclusion so that you can provide some additional guidance on what it is that you'd like to see out of an improvement here.
