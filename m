From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cudart-12.8.90.drv
Date: Thu, 30 Oct 2025 14:31:07 +0000
Message-ID: <456928.c3468324078@nixpkgs.nixlore.dev>
In-Reply-To: <456928@nixpkgs.nixlore.dev>
References: <456928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456928#issuecomment-3468324078
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I understand that, and I have dealt with that issue maintaining packages that depend on CUDA. But I’m not sure that “I want to use <insert small pkg> with CUDA on my desktop” should result in “I now have to rebuild Firefox from source”. Rebuilding Firefox from source is not tenable for the majority of users, so I don’t think global `config.cudaSupport = true` is viable for a lot of desktop users.

An alternative is perhaps recommending using a wholly separate nixpkgs instantiation in users’ configs (one with CUDA, one without) (I assume this would work…something thinking aloud here). I think that it probably reasonable but, if that is to be a recommendation, it should probably be documented how and why.
