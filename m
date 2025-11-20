From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git.hq.sig7.se blocks connections due to overly strict rate limits
Date: Thu, 20 Nov 2025 12:09:46 +0000
Message-ID: <463147.c3557687864@nixpkgs.nixlore.dev>
In-Reply-To: <463147@nixpkgs.nixlore.dev>
References: <463147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/463147#issuecomment-3557687864
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> would me mirroring it be ok as a last resort?

I don't think you can reasonably mirror this. You certainly don't want to mirror this without automation. But when you mirror it to GitHub and implement automation in GHA - you are already blocked.

Any mirror that is not implemented from their side will necessarily be pull-based, aka it will need to repeatedly fetch the upstream source to check whether there are any updates. Will this be less traffic than caused by Nixpkgs otherwise? I doubt it.
