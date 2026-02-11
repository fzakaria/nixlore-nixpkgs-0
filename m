From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pj: init at 1.11.0
Date: Wed, 11 Feb 2026 11:37:46 +0000
Message-ID: <488434.c3883878526@nixpkgs.nixlore.dev>
In-Reply-To: <488434@nixpkgs.nixlore.dev>
References: <488434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488434#issuecomment-3883878526
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, @josephschmitt 

You can remove `"-w"` : https://tip.golang.org/doc/go1.22
And change `rev` to `tag`
Also you can try  `forceFetchGit` : https://github.com/NixOS/nixpkgs/blob/master/doc/build-helpers/fetchers.chapter.md
You have another idea ? @GaetanLepage 

Best Regards
