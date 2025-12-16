From: "ethernet8023" <ethernet8023@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.cudnn: add missing nvrtc runtime dependency
Date: Tue, 16 Dec 2025 23:39:28 +0000
Message-ID: <471394.c3662901026@nixpkgs.nixlore.dev>
In-Reply-To: <471394@nixpkgs.nixlore.dev>
References: <471394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471394#issuecomment-3662901026
X-GitHub-Login: ethernet8023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > cudnn dlopens nvrtc at runtime.
> 
> This might be true, but at least that doesn't happen in your logs: https://gist.github.com/arilotter/0993568341df8df1cc9aa422b6735cfd#file-gistfile1-txt-L2130-L2144
> 
> H'm, and you've already confirmed this change solves your problem?

yeah you're right. huh. I'm even more confused now. 
i can confirm the change does solve my issue, and my repro script from the linked issue passes after this change. 

I'm so confused 😭
