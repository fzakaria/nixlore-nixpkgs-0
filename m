From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: require GitHub handle (enforce via CI)
Date: Wed, 27 Aug 2025 07:03:11 +0000
Message-ID: <437085.c3227016957@nixpkgs.nixlore.dev>
In-Reply-To: <437085@nixpkgs.nixlore.dev>
References: <437085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437085#issuecomment-3227016957
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also let's not forget one other important fact: Having a GitHub handle in the maintainer entry is *not* just about notifications. It's also about joining the NixOS org and having privileges. We *expect* maintainers to be able to deal with issues about their packages. We expect them to be able to close issues that are about their packages, but not relevant or already solved etc. To a certain degree we also hope to have maintainers help with *other* issues, too, helping to manage this huge backlog of stuff.

Once a GitHub handle is added to a maintainer entry, they will be automatically invited to the NixOS org and will automatically receive these permissions when accepting the invitation.

This is important and can *only* be done with an associated GitHub handle.
