From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/kanidm: assertion is too restrictive (especially since `entryManagement.migrations`)
Date: Tue, 06 Oct 2026 13:16:01 +0000
Message-ID: <570809.c6017093699@nixpkgs.nixlore.dev>
In-Reply-To: <570809@nixpkgs.nixlore.dev>
References: <570809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570809#issuecomment-6017093699
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't use provision and don't tend to work on it. I'd encourage you to open a PR if you want to change assertions here. I won't be fixing this.

My recommendations continues to be to use the tooling upstream gives us. Now that we have entry management, I would direct users to that. Looking at their docs those migrations definitely can remove users/groups by setting the state to absent. If you asked me I'd either make the two methods mutually exclusive or deprecate provision, but that's likely an unpopular opinion.
