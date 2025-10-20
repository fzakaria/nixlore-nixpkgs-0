From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nxpmicro-mfgtools: fix build with cmake4
Date: Mon, 20 Oct 2025 16:08:22 +0000
Message-ID: <453403.c3422762859@nixpkgs.nixlore.dev>
In-Reply-To: <453403@nixpkgs.nixlore.dev>
References: <453403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453403#issuecomment-3422762859
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> LGTM although I wonder how:
> 
> ```diff
> -cmake_minimum_required(VERSION 3.4)
> +cmake_minimum_required(VERSION 3.5)
> ```
> 
> would provide support for CMake V4.
> 
> Any idea @Sigmanificient ?

I mean... If upstream is happy with bare minimum, who am I to complain.
