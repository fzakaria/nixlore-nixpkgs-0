From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixpkgs-plugin-update: prefer release tags by default
Date: Sun, 19 Apr 2026 23:06:45 +0000
Message-ID: <510468.c4277030794@nixpkgs.nixlore.dev>
In-Reply-To: <510468@nixpkgs.nixlore.dev>
References: <510468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510468#issuecomment-4277030794
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Very nice work! I remember you checked that we didn't significantly downgraded anything in this effort, right?
> 
> This is just an update forward approach atm. We don't roll anything back, we just pin to tags/releases when they are newer than the nixpkgs unstable version. If the last tag/release is the same commit as the "unstable" we just changed the version to use the tag reference.

Ok, makes sense. This is what I understood from the commit messages. I wanted to be 100% sure.
