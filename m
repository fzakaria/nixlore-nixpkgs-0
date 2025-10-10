From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake3: init at 3.31.7
Date: Fri, 10 Oct 2025 14:33:45 +0000
Message-ID: <450570.c3390500269@nixpkgs.nixlore.dev>
In-Reply-To: <450570@nixpkgs.nixlore.dev>
References: <450570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450570#issuecomment-3390500269
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Reintroducing CMake 3 and pinning it for packages will _push the whole additional work of getting rid of it to a single person_: The one person who is going to try to remove old, outdated CMake, when it is time. This person is highly likely one of these persons, who is working on staging stuff anyway, so it will just put even more work on these people.

I sympathize with this sentiment, but expunging a package that's useful to many people is the wrong way to go about this. And blocking this PR is a complete non-sequitur.

This PR is also not the place to discuss how to lighten the staging team's load or who should be responsible for removing old packages. So I won't.

> I think the argument for removal was that it will be EOL during the lifetime of 25.11 and we can't make such a change on the stable branch then. At least that's what I understood.

This is not a good reason to throw out a build system that's in use. I don't think we have LTS releases, so how long do you estimate is the lifetime of a release? IOW if we err on the side of caution here, how long do you think we'd be plagued by cmake 3 in a stable release? And what do you think is the worst case outcome?

Would you agree that the advantage of EOL software is that it doesn't change anymore and thus won't need to be updated any more, thus making the support load non-existent?

---

@wolfgangwalther 

> There were specific reasons given not to make this change.

Did I answer all your specific reasons in this comment?

> There were no specific reasons given to make this change.

As per my previous comment, there was a specific reason already in the initial PR summary. Do you disagree?
