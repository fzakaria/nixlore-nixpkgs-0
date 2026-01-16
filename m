From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] knot-dns: 3.5.2 -> 3.5.3
Date: Fri, 16 Jan 2026 19:24:39 +0000
Message-ID: <480682.c3761471070@nixpkgs.nixlore.dev>
In-Reply-To: <480682@nixpkgs.nixlore.dev>
References: <480682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480682#issuecomment-3761471070
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

🤔  perhaps you'd try with the resolver derivations extended with `__darwinAllowLocalNetworking = true;` ?  Though I'm quite confident that the failures won't be related to this update either way.
