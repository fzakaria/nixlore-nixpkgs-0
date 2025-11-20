From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git.hq.sig7.se blocks connections due to overly strict rate limits
Date: Thu, 20 Nov 2025 12:01:12 +0000
Message-ID: <463147.c3557647139@nixpkgs.nixlore.dev>
In-Reply-To: <463147@nixpkgs.nixlore.dev>
References: <463147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463147#issuecomment-3557647139
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not implying that there is a problematic use case to begin with

From [upstream](https://git.hq.sig7.se/github-actions-checkout.txt):
> Requests at a hundred times per hour, for a resource so stable
that it's identified by an SHA checksum. 

Not sure what to say here...

> That's certainly discouraged. Maybe they can set up a mirror to GitHub for this project? If they sync this mirror on a push-basis, they will not have any requests coming in, because nothing needs to check upstream for an update.

I asked them if that would be an option.
In case they decline, would me mirroring it be ok as a last resort?
