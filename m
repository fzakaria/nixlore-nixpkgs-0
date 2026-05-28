From: "zinzilulo" <zinzilulo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper, gcc, gnat, gnat-bootstrap: fix GCC 13 and GNAT 13/14/15 builds on darwin
Date: Thu, 28 May 2026 12:51:35 +0000
Message-ID: <522847.c4564139264@nixpkgs.nixlore.dev>
In-Reply-To: <522847@nixpkgs.nixlore.dev>
References: <522847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522847#issuecomment-4564139264
X-GitHub-Login: zinzilulo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > @zinzilulo would you like to make a backport, or would you like me too? Just so we can get these changes in the new 26.05 release.
> > 
> > 
> > Hi, I’ve already created [the backport branch](https://github.com/zinzilulo/nixpkgs/tree/backport-522847-to-staging-26.05), but I’m not very familiar with the backport process yet. I don’t have write access to the repository, so I’m unable to push the branch upstream. It would be great if you could help with the final steps to get the changes into the 26.05 staging branch. If still possible, I’d also like these changes to be backported to 25.11.
> 
> Sure thing! Creating a backport is just another pull request. You branch off from the `staging-26.05` (or `staging-25.11`), and then cherry pick the commits as the nixpkgs-ci bot said above, and then just push to your copy of the repo and open a pull request against that same branch. Here's one I did a bit back for an example #505938. Then it's just approved in much the same name as a normal PR. That make sense?

Hi, that’s very helpful. I’ve now created the backport PRs: #525192 and #525200. Thanks everyone for the input and assistance!
