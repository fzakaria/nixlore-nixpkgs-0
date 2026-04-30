From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: drop DHE usage
Date: Thu, 30 Apr 2026 13:01:56 +0000
Message-ID: <515057.c4352663213@nixpkgs.nixlore.dev>
In-Reply-To: <515057@nixpkgs.nixlore.dev>
References: <515057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515057#issuecomment-4352663213
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the cleanup I intended to do after branch-off. We are now in breaking changes freeze and people will get a warning if they set up dhparams through this option, that's why I think this is mitigated to the degree that is right now possible.

Let's merge after branch-off (May 18th).
