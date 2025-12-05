From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libedit: fix cygwin build
Date: Fri, 05 Dec 2025 19:39:24 +0000
Message-ID: <468201.c3618312919@nixpkgs.nixlore.dev>
In-Reply-To: <468201@nixpkgs.nixlore.dev>
References: <468201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468201#issuecomment-3618312919
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW --- no idea if you did this already but mentioning it just in case --- if you base these PRs off `git merge-base master staging`, you can send to staging while not causing such terrible rebuilds on your own machine (due to bringing in other `staging` changes) which can help keep track of things.
