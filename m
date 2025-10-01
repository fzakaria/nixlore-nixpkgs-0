From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_latest_libre: mark as broken
Date: Wed, 01 Oct 2025 08:41:55 +0000
Message-ID: <447562.c3355331094@nixpkgs.nixlore.dev>
In-Reply-To: <447562@nixpkgs.nixlore.dev>
References: <447562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447562#issuecomment-3355331094
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The kernel update script already runs the libre update script, so in theory that should already be happening.  It might be that the libre update script has broken, but it could also just be that libre tends to lag, and so there won't be a new version ready to update to when new kernels come out.
