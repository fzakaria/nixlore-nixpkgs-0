From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] citrix_workspace: 26.01.0.150 -> 26.04.0.73
Date: Wed, 17 Jun 2026 23:39:06 +0000
Message-ID: <529980.c4736462969@nixpkgs.nixlore.dev>
In-Reply-To: <529980@nixpkgs.nixlore.dev>
References: <529980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529980#issuecomment-4736462969
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I can't even click on blue hyperlinks in this webkit2gtk version in nixpkgs...
> 
> Were you able to confirm that this is indeed caused in webkit2gtk and not in citrix_workspace?

I was able to recreate it with the built in webkit2gtk mini browser iirc and i had found some related upstream bugs to 0 height links.. i'll see if i can find it again. When I was looking into it the webkitgtk inspector didn't even registered the links as existing to be `inspectable`
