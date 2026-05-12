From: "philocalyst" <philocalyst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libfyaml: fixed building issues
Date: Tue, 12 May 2026 01:47:38 +0000
Message-ID: <515614.c4426654452@nixpkgs.nixlore.dev>
In-Reply-To: <515614@nixpkgs.nixlore.dev>
References: <515614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515614#issuecomment-4426654452
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also upstream HAS fixed the main none required issue, but they did it in two commits ([left around some code](https://github.com/pantoniou/libfyaml/commits/HEAD/configure.ac))  I find the internal patch O.K for now rather than the awkward double-patch. Either one we will remove next update.

I also [opened a PR](https://github.com/pantoniou/libfyaml/pull/294) for the other patch, which assuming it's merged, would open a door for both being removed next bump !!
