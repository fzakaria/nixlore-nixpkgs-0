From: "Curious-r" <Curious-r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rime-wanxiang: custom patches don't work
Date: Fri, 29 Aug 2025 16:02:23 +0000
Message-ID: <437188.c3237527118@nixpkgs.nixlore.dev>
In-Reply-To: <437188@nixpkgs.nixlore.dev>
References: <437188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/437188#issuecomment-3237527118
X-GitHub-Login: Curious-r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it fcitx5? The menu looks similar to mine:
> https://private-user-images.githubusercontent.com/161540043/483644224-07181e01-408f-411b-b3d4-5b0264c199f2.png?jwt=eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3NTY0Nzc2MDgsIm5iZiI6MTc1NjQ3NzMwOCwicGF0aCI6Ii8xNjE1NDAwNDMvNDgzNjQ0MjI0LTA3MTgxZTAxLTQwOGYtNDExYi1iM2Q0LTViMDI2NGMxOTlmMi5wbmc_WC1BbXotQWxnb3JpdGhtPUFXUzQtSE1BQy1TSEEyNTYmWC1BbXotQ3JlZGVudGlhbD1BS0lBVkNPRFlMU0E1M1BRSzRaQSUyRjIwMjUwODI5JTJGdXMtZWFzdC0xJTJGczMlMkZhd3M0X3JlcXVlc3QmWC1BbXotRGF0ZT0yMDI1MDgyOVQxNDIxNDhaJlgtQW16LUV4cGlyZXM9MzAwJlgtQW16LVNpZ25hdHVyZT1lNjRkNDg3YTdmZjhlM2M4NzQxYTlkYWNhOWU3OWFiOTVkMzQxNmU5YTU1NDUwOGRjMjdhMjcwZDYwYzA3ZTEwJlgtQW16LVNpZ25lZEhlYWRlcnM9aG9zdCJ9.WIhfWoXqqC_XaDnj4Hfq6igNZJJifeqfJn64n5fPxug
>
> where the "Deploy" button lies in the secondary menu of "万象拼音".
>
> If it is not, try deploying the IME with `rime_deployer`, which can be found in the `librime` package.
>
> Actually, [#437189](https://github.com/NixOS/nixpkgs/pull/437189) is good because the compilation at build-time is really unnecessary. But I doubt whether this issue is relevant.

Ohhh! I found it, after remove `build` subdir and redeploy, it works.

I'm not very familiar with rime. Thank you for your patient reply! Should I close this issue and PR?
