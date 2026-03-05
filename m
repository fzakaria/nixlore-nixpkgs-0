From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ollama: 0.17.4 -> 0.17.6
Date: Thu, 05 Mar 2026 19:00:14 +0000
Message-ID: <496844.c4007045099@nixpkgs.nixlore.dev>
In-Reply-To: <496844@nixpkgs.nixlore.dev>
References: <496844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496844#issuecomment-4007045099
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 0.17.7-rc0 has fixes for qwen3.5 context. But yeah, let's wait for release.
> 
> 
> 
> The main thing I don't understand is how proxyVendor = true; was supposed to work,
> 
> and why I had to do all this junk in preBuild. Am I doing it wrong?
> 
> Why do I have to copy all these C files into the vendor directories?
> 
> Should I have used additional -I flags instead? To what directories in what variables?


Maybe this only applies to unstable releases and stable releases do not need this.
