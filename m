From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ncps: fails, db migration path since v0.5.2 -> v0.6.0 (PR #477912)
Date: Sat, 17 Jan 2026 21:52:37 +0000
Message-ID: <480598.c3764384003@nixpkgs.nixlore.dev>
In-Reply-To: <480598@nixpkgs.nixlore.dev>
References: <480598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480598#issuecomment-3764384003
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bbigras I think he's referring to these options: https://docs.ncps.dev/user-guide/configuration/reference#upstream-connection-timeouts

Be aware that the documentation is currently for unreleased v0.7 (I recently introduced this documentation and it still needs work to separate stable/dev). For the current 0.6 release, it's best to refer to either `ncps --help` or the codebase: https://github.com/kalbasit/ncps/blob/release-0.6/cmd/serve.go
