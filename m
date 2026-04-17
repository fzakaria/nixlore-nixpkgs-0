From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] radare2: 6.1.2 -> 6.1.4 , add updateScript, versionCheckHook
Date: Fri, 17 Apr 2026 23:06:19 +0000
Message-ID: <511014.c4271822108@nixpkgs.nixlore.dev>
In-Reply-To: <511014@nixpkgs.nixlore.dev>
References: <511014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511014#issuecomment-4271822108
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you also please update iaito to 6.1.4? It won't build otherwise.

I was on it actually when i saw that nixpkgs-review fail to build iaito (took almost 15 minutes to build the package for me just to see it fail ...)

@azahi do you have an answer regarding future updates of both packages? should the r2 update script call the iaito update script and vice versa?
