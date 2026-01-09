From: "KNOXDEV" <KNOXDEV@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python313Packages.dateparser
Date: Fri, 09 Jan 2026 16:23:12 +0000
Message-ID: <478456.c3729663417@nixpkgs.nixlore.dev>
In-Reply-To: <478456@nixpkgs.nixlore.dev>
References: <478456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478456#issuecomment-3729663417
X-GitHub-Login: KNOXDEV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Side note, I was under the impression that Nix makes great attempts to avoid leaking the current date during its build process in order to be as pure as possible. How is it that this build starts failing without any changes to the package? Doesn't seem very reproducible.
