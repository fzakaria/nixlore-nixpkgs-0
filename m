From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter-grammars: enable __structuredAttrs
Date: Mon, 06 Jul 2026 16:37:20 +0000
Message-ID: <538991.c4895276102@nixpkgs.nixlore.dev>
In-Reply-To: <538991@nixpkgs.nixlore.dev>
References: <538991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538991#issuecomment-4895276102
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it got dropped during merge conflict resolution in staging-next -> staging merge after the wasi support was added to master. I was able to replicate it dropping `env` with using `mergiraf` and just auto resolving the conflict from the merge.
