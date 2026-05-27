From: "MatthieuGomes" <MatthieuGomes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Split kate into kate & kwrite
Date: Wed, 27 May 2026 13:38:47 +0000
Message-ID: <524536.c4555032348@nixpkgs.nixlore.dev>
In-Reply-To: <524536@nixpkgs.nixlore.dev>
References: <524536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524536#issuecomment-4555032348
X-GitHub-Login: MatthieuGomes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why is this being done, 

Because when one asks to install package X, one wants package X, not X, Y & Z, except if Y & Z are needed for X to be installed... In that case, kate doesn't need kwrite to be installed and vice versa : therefore, it seems logical to split those 2 into separate packages. 

> and why is it being done like this?

Because I'm a newbie, and I don't see other solution than just get rid of the line that causes both packages to be installed. But feel free to suggest something else and/or explain why this solution is bad, how can I improve it, some documentation, etc. I did my best, sorry if it's not satisfactory enough, but I'm open to suggestions and improvement.

> I still fail to see a real point.

Just make the program do what it tells : install Kate, not Kate & Kwrite. That's it.
