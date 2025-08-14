From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake: split into multiple files using module system
Date: Thu, 14 Aug 2025 17:39:20 +0000
Message-ID: <431169.c3189326918@nixpkgs.nixlore.dev>
In-Reply-To: <431169@nixpkgs.nixlore.dev>
References: <431169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431169#issuecomment-3189326918
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd swear I'd talked about this possibility in an issue before, but I can't seem to find it, so here we go.
> 
> I'm open to the idea because I believe it would further the main goal of creating a standard interface for reusable packaging/configuration logic, but I have to say that it requires _a lot_ of saying no, which we'll have to enforce in CI here with mandatory CODEOWNERS approval. Each nut and bolt needs to be looked after, as in Hyrum's law. It requires an unusual intimacy with evaluation semantics and a review process where that's front and center. Much like the module system, but without being reminded of the code being the module system. Not unattainable at all, but required nonetheless.
> 
> Also I would like Hercules CI to be credited in a visible way, because that thing has not paid for itself. Can't force anyone to, because it's open source, so just putting that out there 🤷
> 
> Another mild concern is coupling with Nixpkgs. Now that could be well covered by the review process, but being stuck with an old flake-parts because you want stable NixOS? That would be new, and unnecessary, while users may feel that it is necessary. We don't have that kind of problem in the status quo. Similarly, the threshold to having multiple nixpkgs versions in one flake would increase a bit.

Backport of flake-parts can happen though right?
