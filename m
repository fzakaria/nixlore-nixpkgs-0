From: "tiferrei" <tiferrei@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] markitdown: refactor dependencies
Date: Fri, 29 May 2026 20:05:07 +0000
Message-ID: <522839.c4579430623@nixpkgs.nixlore.dev>
In-Reply-To: <522839@nixpkgs.nixlore.dev>
References: <522839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522839#issuecomment-4579430623
X-GitHub-Login: tiferrei
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@malikwirin I searched every package in the repository that referenced `markitdown`, and updated their dependencies to include not only `markitdown`, but also the optional dependencies that said packages reference in the official package sources. 

I believe I have updated `markitdown-mcp` appropriately, did I miss something?
