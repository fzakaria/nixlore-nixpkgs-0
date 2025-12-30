From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fresh-editor: init at 0.1.67
Date: Tue, 30 Dec 2025 17:10:14 +0000
Message-ID: <475139.c3699978869@nixpkgs.nixlore.dev>
In-Reply-To: <475139@nixpkgs.nixlore.dev>
References: <475139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475139#issuecomment-3699978869
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I like reusing the fetchLibrustyV8 from deno, as it means we get updates from them, rather than having to maintain that version via an update script.
> 
> As it’s mentioned in deno, it’s not recommended to use the fetchLibrustyV8 for external packages. Maintaining it separately is a more common way.

I did see that, but I also noticed in the original pull request that they now export that in passthrough with the intention of making it reusable - which was also mentioned in the original pull request.

From this I concluded that the notice is probably out of date. Do you view that differently?
