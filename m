From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lessc: prune deps before installing
Date: Fri, 06 Nov 2026 12:36:18 +0000
Message-ID: <576676.c6684964727@nixpkgs.nixlore.dev>
In-Reply-To: <576676@nixpkgs.nixlore.dev>
References: <576676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576676#issuecomment-6684964727
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmmm, https://github.com/less/less.js/blob/master/packages/less/package.json#L111


they are in the wrong category there. Maybe you need to add the plugin to your project? Otherwise we either revert this or find a fitting fix.
