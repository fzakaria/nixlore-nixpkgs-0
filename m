From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: 8548 -> 8664
Date: Sat, 04 Apr 2026 18:23:24 +0000
Message-ID: <506681.c4187537487@nixpkgs.nixlore.dev>
In-Reply-To: <506681@nixpkgs.nixlore.dev>
References: <506681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506681#issuecomment-4187537487
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > why is the removal changed?
> > 
> > 
> > llama-cpp doesn't use .gz for index.html anymore apparently [ggml-org/llama.cpp@4a00bbf](https://github.com/ggml-org/llama.cpp/commit/4a00bbfed62a9714bc94a3431e6cc37615b175a2)
> > not sure what he did there tho
> 
> The change removes files which are regenerated during build, though interestingly it builds fine without them being removed, I just thought that keeping behavior close to what was there previously would be good.
> 
> Also `shopt -s extglob` just allows `!(file)` to be used.

@philiptaron do you think we should just keep all the files if it works fine? seems like more work to keep the globs safe. we need to download and store the files anyway.
