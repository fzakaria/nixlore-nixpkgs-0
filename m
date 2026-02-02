From: "sarcasticadmin" <sarcasticadmin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] beeper: fix broken sed for auto_update_disabled
Date: Mon, 02 Feb 2026 23:44:20 +0000
Message-ID: <484180.c3837857898@nixpkgs.nixlore.dev>
In-Reply-To: <484180@nixpkgs.nixlore.dev>
References: <484180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484180#issuecomment-3837857898
X-GitHub-Login: sarcasticadmin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When it says "2 pending checks" for darwin (that I think don't really apply here), does that affect merge-ability? If so, should we change that to reflect that this package only targets Linux?

Im not sure about those tests but this package already has `platforms = [ "x86_64-linux" ];` set in meta
