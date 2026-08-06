From: "nick-linux8" <nick-linux8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frei0r & gavl: gate gavl to linux & add the cmake flag to disable
Date: Thu, 06 Aug 2026 16:40:06 +0000
Message-ID: <549406.c5207514328@nixpkgs.nixlore.dev>
In-Reply-To: <549406@nixpkgs.nixlore.dev>
References: <549406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549406#issuecomment-5207514328
X-GitHub-Login: nick-linux8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rolled all these changes into #549747 to have 1 merge and fix all build failures. It also prevents merge conflicts between whichever merges first. Figured it would make it easier(and faster for fixing channels since Hydra will just have to build once)
