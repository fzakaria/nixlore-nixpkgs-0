From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] treefmt: init typos check
Date: Sat, 21 Feb 2026 10:20:19 +0000
Message-ID: <455924.c3938562910@nixpkgs.nixlore.dev>
In-Reply-To: <455924@nixpkgs.nixlore.dev>
References: <455924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455924#issuecomment-3938562910
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm leaning towards the direction of @SigmaSquadron.
Let's enable typo checking where it matters most first. 
That is documentation. Smallest subset being .md files.

We can extend that later to options and doc-comments, which also lands in documentation.

On the devX part there should be a good way to execute our linters locally.
