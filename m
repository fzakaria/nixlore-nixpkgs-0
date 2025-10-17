From: "Lillecarl" <Lillecarl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use default python3 for kluctl
Date: Fri, 17 Oct 2025 16:03:21 +0000
Message-ID: <452519.c3416170859@nixpkgs.nixlore.dev>
In-Reply-To: <452519@nixpkgs.nixlore.dev>
References: <452519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452519#issuecomment-3416170859
X-GitHub-Login: Lillecarl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'll look into adding a test that calls kluctl render to make sure that the Jinja version kluctl bundles is compatible. Thanks for the feedback. (I do think it's pretty silly considering Jinja2 is pure Python, so it won't be high on the list)
