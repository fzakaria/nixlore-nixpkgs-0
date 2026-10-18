From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafanaPlugins: fix update script writing wrong zipHash
Date: Sun, 18 Oct 2026 18:20:46 +0000
Message-ID: <572162.c6253457130@nixpkgs.nixlore.dev>
In-Reply-To: <572162@nixpkgs.nixlore.dev>
References: <572162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572162#issuecomment-6253457130
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean lets clean up your current fix so it could land. Generating list of packages from a smaller list of e.g. toml or json definitions has prior art around nipxkgs (check that prior art out) and seems like an okay idea to me, but I'm neither a committer nor a significant decision maker to be able to give you a go/no go on that.

If you have appetite for implementing something like that, I'd say its better to keep that to a new PR as well.
