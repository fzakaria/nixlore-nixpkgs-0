From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/99] cudaPackages: build redists from manifests and add CUDA 13
Date: Fri, 31 Oct 2025 10:47:24 +0000
Message-ID: <437723.c3472472072@nixpkgs.nixlore.dev>
In-Reply-To: <437723@nixpkgs.nixlore.dev>
References: <437723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437723#issuecomment-3472472072
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Actually #457120 isn’t a breaking change in itself, just a way to work around the `config` breaking change introduced here (at the expense of compatibility across stable and unstable), so I shouldn’t double‐count it.

@emilazy In case it helps at all, I've just updated the release note for that PR to suggest a change to users' configuration that allows the same configuration to work in both stable and unstable.

For my particular concern, #456994, I don't have any particular preference between backing out the relevant changes from this PR and revisiting them in 26.05, taking #457038 as a safe fix and considering #457120 in 26.05, or taking #457120 now. I'll leave that decision to folks much better versed in the release processes and cycles and preferences!
