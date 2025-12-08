From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchpijul: add mirror support
Date: Mon, 08 Dec 2025 14:17:47 +0000
Message-ID: <467890.c3627153340@nixpkgs.nixlore.dev>
In-Reply-To: <467890@nixpkgs.nixlore.dev>
References: <467890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467890#issuecomment-3627153340
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we're saying different things, or maybe seeing things from different perspectives.

Suppose there's a PR that bumps a package version, updating a FOD in the process. When I review that PR, I check to see that it works: I build the derivation and check that I don't get any hash problems. Now suppose there are mirrors on that FOD. I'll check the first one, but I have no idea whether all the other possible URL values result in the same hash. Because I can't check that, I don't know if the mirror situation has rotted. [Based on history, it likely has](https://github.com/NixOS/nixpkgs/pull/409110).

That's what I mean when I say I'm leery of mirror support in general.
