From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] n8n: fix pnpmDeps.hash
Date: Thu, 29 Oct 2026 16:06:09 +0000
Message-ID: <580341.c6501864010@nixpkgs.nixlore.dev>
In-Reply-To: <580341@nixpkgs.nixlore.dev>
References: <580341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580341#issuecomment-6501864010
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this was caused by a backported sqlite bump: https://github.com/NixOS/nixpkgs/pull/553231.

On unstable, we've run into this issue and only fixed it in unstable: https://github.com/NixOS/nixpkgs/pull/538919, since it has some breaking changes I didn't want to backport it, but since the sqlite bump was backported we have to do it.
