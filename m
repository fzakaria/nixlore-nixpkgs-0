From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clash-verge-rev: 2.5.2 -> 2.5.10
Date: Thu, 12 Nov 2026 23:50:09 +0000
Message-ID: <567454.c6839382875@nixpkgs.nixlore.dev>
In-Reply-To: <567454@nixpkgs.nixlore.dev>
References: <567454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567454#issuecomment-6839382875
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > One non-blocking nitpick, and a trivial merge conflict to resolve, then I think this is good to go.
> > **However** I think this probably counts as a breaking change, so should probably wait for the 26.11 branch-off to happen. #567567 has that scheduled for 23 November.
> 
> I don't think it is a breaking change, because the service name is internal implementation, the user should only use the provided interface `programs.clash-verge`

I don't think that's true; a user who (say) wants to adjust the `Nice=` setting for the service will have had to do so using the existing service name.

I'm aware I'm more paranoid than a lot of people about what counts as a breaking change -- blame years of working in telecoms -- but I'd prefer to err on the side of caution.
