From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neofetch: drop
Date: Fri, 08 May 2026 21:30:19 +0000
Message-ID: <495887.c4410014164@nixpkgs.nixlore.dev>
In-Reply-To: <495887@nixpkgs.nixlore.dev>
References: <495887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495887#issuecomment-4410014164
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that we could've communicated the removal of neofetch more clearly, especially due to its large user base. There's https://github.com/NixOS/nixpkgs/pull/501520 to suggest more alternatives to neofetch. How about also adding a nixpkgs release note? We could still get that in before 26.05.

However, I disagree that neofetch should be re-added. Imo we should keep the amount of packages that are unmaintained upstream to a minimum. In this case, upstream has communicated clearly that there will be no further maintenance by [archiving the repository](https://github.com/dylanaraps/neofetch). Therefore I believe we should follow suit with other distros that have dropped neofetch.

In the worst case, if users really don't want to migrate to one of the many alternatives, they still have the option to package neofetch themselves. But it isn't a good fit for nixpkgs anymore imo.
