From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: remove redundant patches and replaceVars
Date: Thu, 16 Apr 2026 14:15:41 +0000
Message-ID: <510565.c4260759004@nixpkgs.nixlore.dev>
In-Reply-To: <510565@nixpkgs.nixlore.dev>
References: <510565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510565#issuecomment-4260759004
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought @teto had a PR where he introduced it and added it to a plugin but I remember a comment about a hesitancy to add it to others. But, like you said... maybe it's been long enough that it shouldn't be a primary concern anymore now that the `runtimeDeps` has been out there to work with. I only fear breaking the plugin unexpectedly for users without our wrapper. But, the maintenance tech debt of package patches should be weighed more than a few plugins breaking for external consumers without using the nixpkgs wrapper.
