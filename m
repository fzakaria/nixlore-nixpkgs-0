From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octavePackages.buildOctavePackage: move OCTAVE_HISTFILE into env
Date: Wed, 25 Mar 2026 13:48:12 +0000
Message-ID: <502541.c4126761016@nixpkgs.nixlore.dev>
In-Reply-To: <502541@nixpkgs.nixlore.dev>
References: <502541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502541#issuecomment-4126761016
X-GitHub-Login: ravenjoad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Is the env attrset now the one used to declare environment variables for package builds?
> 
> Yes.

Ok, cool! If no rebuilds happened (other than the `structuredAttrs` one), then everything LGTM!
