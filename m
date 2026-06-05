From: "ddogfoodd" <ddogfoodd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lazyjj, blazingjj: mark as broken
Date: Fri, 05 Jun 2026 19:05:26 +0000
Message-ID: <528347.c4634626995@nixpkgs.nixlore.dev>
In-Reply-To: <528347@nixpkgs.nixlore.dev>
References: <528347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528347#issuecomment-4634626995
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The test in both upstreams, `commander::files::tests::get_file_diff`, to me [are testing `jj diff` output](https://github.com/Cretezy/lazyjj/blob/1be13be98e9dd62a27fe3c93037de223b3615d32/src/commander/files.rs#L131), not the behaviour of the TUI itself. So to me that doesn't really matter and can be ignored. Thus I'd vouch for disabling that test and not marking as broken. Would probably save us from some frustrated users too, since a breaking change is always better than not building at all anymore...

Thank you for investigating! Sounds reasonable.
