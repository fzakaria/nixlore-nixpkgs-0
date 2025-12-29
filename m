From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: increase FD_SETSIZE on darwin to 4096
Date: Mon, 29 Dec 2025 01:21:55 +0000
Message-ID: <474914.c3695222762@nixpkgs.nixlore.dev>
In-Reply-To: <474914@nixpkgs.nixlore.dev>
References: <474914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474914#issuecomment-3695222762
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(As discussed in Matrix MacOS room) This potentially exposes unaware code to overflows if not handled properly. It also risks UB for ecosystems that don't use the wrapper. We'll have to localize the fix to glib.
