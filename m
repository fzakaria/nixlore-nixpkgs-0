From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnucash: Documentation doesn't work
Date: Sat, 31 Jan 2026 07:52:13 +0000
Message-ID: <485355.c3827832970@nixpkgs.nixlore.dev>
In-Reply-To: <485355@nixpkgs.nixlore.dev>
References: <485355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/485355#issuecomment-3827832970
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is kind of hard to express this dependency in just the gnucash derivation... In a sense it is similar to how you need a valid browser to open online docs for some app but it would make little sense to put the browser dependency in the app derivation.
We could make this clearer in the error message to avoid confusing users, though. There was a similar review comment when we first fixed the gnucash docs.
