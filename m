From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] podman-desktop: patch for deadlock on darwin
Date: Mon, 01 Jun 2026 22:34:54 +0000
Message-ID: <526224.c4597043997@nixpkgs.nixlore.dev>
In-Reply-To: <526224@nixpkgs.nixlore.dev>
References: <526224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526224#issuecomment-4597043997
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the other two patches are legit and can stand independently of the deadlock issue. You can send them in a separate PR (or two). I am not sure the PR you linked will fix the deadlock problem you experience - at least not unless you opt in the new option, which we can't in general assume users will. So please report a bug if you think it's still real.
