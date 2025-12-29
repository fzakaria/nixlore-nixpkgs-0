From: "mytagssma" <mytagssma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] btop: Security wrapper add cap perfmon+ep
Date: Mon, 29 Dec 2025 06:18:27 +0000
Message-ID: <474935.c3695553676@nixpkgs.nixlore.dev>
In-Reply-To: <474935@nixpkgs.nixlore.dev>
References: <474935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474935#issuecomment-3695553676
X-GitHub-Login: mytagssma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > `btop` can display CPU and GPU performance counters via Linux perf events
> 
> Could you elaborate more on that? Is it only for CPU wattage and Intel GPU wattage?
> 
> I'm using an AMD CPU with integrated GPU and GPU wattage does show up but CPU doesn't.

i only have a intel cpu with iGPU , so i can't tell weather it will work , it does fix not showing gpu usage.
you can try add this security.wrapper snippet from this or maybe you have tried 

i found this issues 
    https://github.com/NixOS/nixpkgs/issues/424986  
    https://github.com/NixOS/nixpkgs/issues/297487 ( i think this is what you mean )
