From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.lsprotocol: 2023.0.1 -> 2025.0.0
Date: Tue, 06 Jan 2026 09:34:33 +0000
Message-ID: <477297.c3713922968@nixpkgs.nixlore.dev>
In-Reply-To: <477297@nixpkgs.nixlore.dev>
References: <477297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477297#issuecomment-3713922968
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Cause you didn't fix it properly using overrideScope.

Yes, but this was not required at the time I made my fix, right? Am I understanding this incorrectly?

> This PR was opened before yours fixing atopile on master so it's quite unreasonable of you to expect me to now also add a fix for that.

Sure, that makes sense. How would you suggest fixing it now? Doing the same kind of overrides as in `pkgs/by-name` packages?
