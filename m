From: "herbetom" <herbetom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] kanidm: cleanup versions before 1.10 and improve release process
Date: Thu, 01 Oct 2026 20:41:23 +0000
Message-ID: <569150.r5385058189@nixpkgs.nixlore.dev>
In-Reply-To: <569150@nixpkgs.nixlore.dev>
References: <569150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569150#pullrequestreview-5385058189
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a bit torn with no longer marking it as unsupported. Unfortunately I know of enough people who completely ignore simple warnings.
(There also are enough who ignore knownVulnerabilities but i don't think there's much you can do in those cases.)

But i also forgot to do it last time around so there's that.

I would propose to try to better remember to do that. Maybe the workflow could be to open the unsupported=true PR as a Draft directly while adding the EoL Date?
