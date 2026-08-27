From: "orzklv" <orzklv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] e-imzo: add disable-startup option
Date: Thu, 27 Aug 2026 12:18:40 +0000
Message-ID: <541835.c5439018951@nixpkgs.nixlore.dev>
In-Reply-To: <541835@nixpkgs.nixlore.dev>
References: <541835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541835#issuecomment-5439018951
X-GitHub-Login: orzklv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is that a standard usecase to use e-imzo-manager?

When we were developing [E-IMZO Manager](https://git.oss.uzinfocom.uz/xinux/e-imzo-manager), we expected the service to be on all of the time. However, later we added a way for users to turn the user service on whenever they need after what, we decided to add option to disable auto-startup. 

Btw, thank you for auostart, really appreciated @SuperSandro2000! Resolved the issues.
