From: "oskarwires" <oskarwires@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claude-code: fix permissions on seccomp helper
Date: Thu, 23 Apr 2026 19:24:06 +0000
Message-ID: <510952.c4307219022@nixpkgs.nixlore.dev>
In-Reply-To: <510952@nixpkgs.nixlore.dev>
References: <510952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510952#issuecomment-4307219022
X-GitHub-Login: oskarwires
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@siraben This is now superseded by #511120, claude-code was replaced with the native binary distribution which embeds seccomp helpers, so the tarball-permissions issue this PR was fixing no longer exists on master! Verified on current master that the original issue this was meant to fix is now gone.. Closing :)
