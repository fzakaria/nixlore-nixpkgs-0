From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2026-09-05
Date: Thu, 10 Sep 2026 14:57:37 +0000
Message-ID: <560469.c5620732217@nixpkgs.nixlore.dev>
In-Reply-To: <560469@nixpkgs.nixlore.dev>
References: <560469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560469#issuecomment-5620732217
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This seems to be a yarn issue, [yarnpkg/berry#7245](https://github.com/yarnpkg/berry/issues/7245)

Thank you for finding this issue @teutat3s, someone in the comments there figured out a dependency was the root cause and I was able to patch it: https://github.com/NixOS/nixpkgs/pull/561938

cc @vcunat
