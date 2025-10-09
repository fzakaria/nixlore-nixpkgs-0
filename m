From: "vdemeester" <vdemeester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tektoncd-cli-pac: 0.38.0 -> 0.37.1
Date: Thu, 09 Oct 2025 07:38:32 +0000
Message-ID: <450080.c3384553007@nixpkgs.nixlore.dev>
In-Reply-To: <450080@nixpkgs.nixlore.dev>
References: <450080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450080#issuecomment-3384553007
X-GitHub-Login: vdemeester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know why the maintainers of this pacakge created first a 0.38.0 tag, then a week later 0.37.1, but in any case i believe that this PR should be closed.

0.37.1 is a bugfix for 0.37.0 that we still support (from the context of pipelines-as-code). This is normal in a project like this, you release a minor version, doesn't necessarily mean you won't release bugfix of older minor versions.

I wonder why @r-ryantm did pick it up, as it's probably not the first time it happens 🤔 .
