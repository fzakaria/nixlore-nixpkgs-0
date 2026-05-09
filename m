From: "Skullman-G" <Skullman-G@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yubal: init at 0.7.2
Date: Sat, 09 May 2026 14:48:58 +0000
Message-ID: <518335.c4412789181@nixpkgs.nixlore.dev>
In-Reply-To: <518335@nixpkgs.nixlore.dev>
References: <518335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518335#issuecomment-4412789181
X-GitHub-Login: Skullman-G
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hello there and welcome to `nixpkgs`. The PR looks overall good, but there are some small things that need tweaking. Not all things I'll suggest are required.
> 
>     * The commit where you add yourself to the maintainer list should be the first and after that you can add yourself as a maintainer of the package directly.
> 
>     * You may get rid of the soupeflous `with expressions;` and only add it where it's needed we don't have bring the entire scope of a set in the package definition(s).
> 
>     * Instead of using `sourceRoot = "source/..."` you may better to use `{src.name}/...`.

Thanks for your review.
I rearranged the commits so that there is only the maintainer commit followed by the package initialization commit.
I also applied all of the corrections you pointed out.
