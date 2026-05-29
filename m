From: "MatthieuGomes" <MatthieuGomes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Split kate into kate & kwrite
Date: Fri, 29 May 2026 19:23:27 +0000
Message-ID: <524536.c4579055086@nixpkgs.nixlore.dev>
In-Reply-To: <524536@nixpkgs.nixlore.dev>
References: <524536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524536#issuecomment-4579055086
X-GitHub-Login: MatthieuGomes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  But why? And again, what problem does it solve? We sometimes split packages if there a strong reason like cli and a gui variants where you might not want the full gui dependencies on a server, but I still don’t get what problem it is that you see.

CLARITY ! And I changed my mind on the idea of splitting the package and suggested to RENAME the package so it clearly shows that both programs are part of it... Or at least mention it in the description ?

> If anything, I would say you could argue that we should have an alias so we could use kdePackages.kwrite in addition to kdePackages.kate.

Why not. 

> You want this split to happen, then petition KDE to split the packages on their side. Then we will follow.

That's why I admitted it wasn't that usefull in the previous message...
