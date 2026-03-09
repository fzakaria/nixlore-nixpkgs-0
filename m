From: "davidkern" <davidkern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracy: 0.11.1 -> {0.11.1, 0.12.2, 0.13.1}
Date: Mon, 09 Mar 2026 13:43:47 +0000
Message-ID: <476455.c4023893969@nixpkgs.nixlore.dev>
In-Reply-To: <476455@nixpkgs.nixlore.dev>
References: <476455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476455#issuecomment-4023893969
X-GitHub-Login: davidkern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I successfully tested this with an application bumped to need 0.13.
> 
> Did anyone test the situation on aarch64-darwin? I didn't see it in ofborg.

Thanks! I've been using this on aarch64-darwin. Only issue is default display size is incorrect on recent darwin. Fix for that is merged upstream but not released yet. Since the user can override display size in their Tracy config, it is just an inconvenience, not a blocker.
