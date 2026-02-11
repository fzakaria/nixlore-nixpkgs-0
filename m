From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasilibc: fix override of fetchgit
Date: Wed, 11 Feb 2026 20:19:51 +0000
Message-ID: <489186.c3886918642@nixpkgs.nixlore.dev>
In-Reply-To: <489186@nixpkgs.nixlore.dev>
References: <489186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489186#issuecomment-3886918642
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the override destroys the spliced package fetchgit and wasilibc is built for a different target architecture. This combination be the problem. I was amazed that the old version already covered this case.
