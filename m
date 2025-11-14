From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghostty: split xdg files into their own outputs
Date: Fri, 14 Nov 2025 00:38:52 +0000
Message-ID: <461350.r3462282840@nixpkgs.nixlore.dev>
In-Reply-To: <461350@nixpkgs.nixlore.dev>
References: <461350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461350#pullrequestreview-3462282840
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see a need to merge this

These new outputs aren't "Nixpkgs conventions" that I've ever really seen around. I also don't know how they would help with "modularity" - splitting the service will still pull in the main bin output, for example

I'm also sure there are other ways to make the binary use NixGL? I'm honestly not too sure how this would even help with it either
