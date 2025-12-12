From: "adrlau" <adrlau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stable-diffusion-cpp: init at master-406-d939f6e
Date: Fri, 12 Dec 2025 16:23:26 +0000
Message-ID: <469575.c3647256696@nixpkgs.nixlore.dev>
In-Reply-To: <469575@nixpkgs.nixlore.dev>
References: <469575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469575#issuecomment-3647256696
X-GitHub-Login: adrlau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did cleanup and update / restructure like you suggested.  
(Not sure if the innlining was like you wanted, so please take a look at that)

Removed the python stuff, because the script seems to have been removed from uppstream.

Added the packages with -vulkan rocm and cuda, with overrides for the support, much like llama-cpp does. 
With that I have now tested on vulkan and cuda now, and seems to work.

I have tried compiling for rocm, but i dont have an officially supported rocm gpu (6700xt), and building the dependency  rocm-llvm-libcxx-6.0.2 fails on my machine. 
I have no way to personally test darwin stuff.
