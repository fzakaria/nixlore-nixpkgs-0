From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fop: add patch to "fix" maven versions
Date: Fri, 22 May 2026 16:33:30 +0000
Message-ID: <522916.c4520649979@nixpkgs.nixlore.dev>
In-Reply-To: <522916@nixpkgs.nixlore.dev>
References: <522916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522916#issuecomment-4520649979
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I suppose the ideal solution would be to submit a PR upstream to have FOP set explicit plugin versions for its currently unversioned plugins (they set versions for some, but not all.)
> 
> > Update The Maven documentation says (in multiple places) this is a "best practice":
> 
> +1 for submitting this patch upstream then :-)

Can you do that?

We probably can't wait until upstream makes the change (and a new release?) because Nixpkgs Maven is very old and we need to move forward with PR #497416. So we either need to update the `mvnHash` or patch `pom.xml` soon. The nice thing about patching `pom.xml` is that it can be done before/independently of the Maven update.
