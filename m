From: "oskarwires" <oskarwires@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: claude-code: sandbox lacks permissions
Date: Thu, 23 Apr 2026 19:23:26 +0000
Message-ID: <510938.c4307213888@nixpkgs.nixlore.dev>
In-Reply-To: <510938@nixpkgs.nixlore.dev>
References: <510938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510938#issuecomment-4307213888
X-GitHub-Login: oskarwires
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolved by #511120, claude-code was replaced with the native binary distribution which embeds seccomp helpers, so the tarball-permissions issue no longer exists on master. Verified on current master that sandbox bash commands work correctly. Closing :)
Edit: sorry, originally posted this on the wrong thread meant for the PR!
