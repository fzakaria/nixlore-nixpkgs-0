From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llama-cpp: enable __structuredAttrs and strictDeps
Date: Sun, 23 Aug 2026 22:28:26 +0000
Message-ID: <555851.c5388818471@nixpkgs.nixlore.dev>
In-Reply-To: <555851@nixpkgs.nixlore.dev>
References: <555851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555851#issuecomment-5388818471
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ❌ 3 packages failed to build:
> 
>     * llama-cpp-vulkan
> 
>     * ramalama
> 
>     * tabby
> 

tabby is unrelated error and broken on master, the vulkan failure is a regression. ramalama is a transitive failure of vulkan!

I think adding `shaderc` to nativeBuildInputs for `llama-cpp-vulkan` will fix. building now
