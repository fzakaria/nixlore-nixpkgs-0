From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [Backport release-25.11] python3Packages.langgraph*: security fixes
Date: Thu, 12 Mar 2026 18:03:22 +0000
Message-ID: <498090.c4048850230@nixpkgs.nixlore.dev>
In-Reply-To: <498090@nixpkgs.nixlore.dev>
References: <498090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498090#issuecomment-4048850230
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Darwin is a little concerning, but we can investigate it in more detail after this is fixed.
> 
> Yeah, x86_64-darwin is a bit of a nightmare.
> 
> I'll look into mmcv on darwin first

@SigmaSquadron it's onnxruntime

@puffnfresh @ck3d It's working on Darwin on master now. Was it good on Darwin last November?
