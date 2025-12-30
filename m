From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: filezilla
Date: Tue, 30 Dec 2025 21:45:25 +0000
Message-ID: <475229.c3700627027@nixpkgs.nixlore.dev>
In-Reply-To: <475229@nixpkgs.nixlore.dev>
References: <475229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475229#issuecomment-3700627027
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've seen this error before; it usually indicates that the FileZilla SVN server is experiencing connectivity issues. Unfortunately, their infrastructure can be unreliable at times.

Edit: I am unable to replicate the issue; it builds fine for me now without any errors. I will use this opportunity to open a PR to update the package to the latest release.
