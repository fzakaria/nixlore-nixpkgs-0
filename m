From: "Notarin" <Notarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Where should DLLs be installed?
Date: Sat, 27 Sep 2025 20:53:37 +0000
Message-ID: <431820.c3342040249@nixpkgs.nixlore.dev>
In-Reply-To: <431820@nixpkgs.nixlore.dev>
References: <431820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431820#issuecomment-3342040249
X-GitHub-Login: Notarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@greg-hellings
> I don't think it gives preferential treatment.

I think we may just agree to disagree. I understand your point, but I still disagree.

> Ultimately, it wouldn't solve the question of whether the GTK dll files that Xiphos depends on should be installed to `lib/` or `bin/`, though.

Depends on where GTK stuff is installed normally. Which I'm pretty sure it's included in every windows app locally.
So I think it should reside in the store, and be symlinked to a packages `Program Files\<name>\libgtk.dll`. At least, that is my take.
