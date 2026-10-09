From: "tomalexander" <tomalexander@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: minimal iso doesn't appear to work in bhyve
Date: Fri, 09 Oct 2026 15:25:55 +0000
Message-ID: <569320.c6083931233@nixpkgs.nixlore.dev>
In-Reply-To: <569320@nixpkgs.nixlore.dev>
References: <569320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569320#issuecomment-6083931233
X-GitHub-Login: tomalexander
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I git bisected the issue to 3016297dcfbe46f73f8b0add912d630ed274ffd2 which is this PR: https://github.com/NixOS/nixpkgs/pull/555741
