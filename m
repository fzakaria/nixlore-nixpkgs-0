From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level/packages-info: pre-evaluate output paths
Date: Sat, 28 Feb 2026 14:32:39 +0000
Message-ID: <487944.c3977244173@nixpkgs.nixlore.dev>
In-Reply-To: <487944@nixpkgs.nixlore.dev>
References: <487944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487944#issuecomment-3977244173
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe some consumers of the json won't be too happy about the increase?  For example, does https://search.nixos.org/packages load this file (to everyone's browser) or something else?  EDIT: it doesn't seem to be this dumb, from a couple minute's glance.
