From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] nominal: update packages to latest versions 2026-01-21
Date: Fri, 23 Jan 2026 19:07:35 +0000
Message-ID: <482317.c3791865748@nixpkgs.nixlore.dev>
In-Reply-To: <482317@nixpkgs.nixlore.dev>
References: <482317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482317#issuecomment-3791865748
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The common practice is to not create new commits, but rather append your changes to other commits so the Git history stays clean. Only make one commit per logical operation which means updating a package and adding a package. A package update can also contain some changes in style at least that's what I'd say. 
Your commits would be `adding yourself to the maintainer list` `updating packages (for each package)` `adding yourself as a maintainer to a package` `removing a package`
