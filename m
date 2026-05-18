From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openmoji-color,openmoji-black: use installFonts hook
Date: Mon, 18 May 2026 08:35:05 +0000
Message-ID: <520425.c4475853933@nixpkgs.nixlore.dev>
In-Reply-To: <520425@nixpkgs.nixlore.dev>
References: <520425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520425#issuecomment-4475853933
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Please change the commit message so that it includes the attribute path of the packages you changed (see the title change I just did).
> 
> This will make CI build the correct packages

First of all it's not building and I will do this change when I fix the building problem. I think it's something to do with the installFonts hook. @pancaek or @Sigmanificient do you perhaps know why it's failing at the install? Because I surely don't. 😆
