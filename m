From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacs: make gc mark trace buffer configurable, disable by default
Date: Fri, 03 Oct 2025 14:15:53 +0000
Message-ID: <448201.c3365858074@nixpkgs.nixlore.dev>
In-Reply-To: <448201@nixpkgs.nixlore.dev>
References: <448201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448201#issuecomment-3365858074
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I understand it, this patch changes the current behavior, but not the API (in the sense that no Elisp package needs patches to work). So I think this is fine.

On the other hand, I remember that Emacs-macport is stuck in version 29. So, please put it on a Boolean guard.
