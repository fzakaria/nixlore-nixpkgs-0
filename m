From: "amusingimpala75" <amusingimpala75@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] angle: fix issue with string interpolation of pkg-config file
Date: Wed, 03 Jun 2026 17:59:46 +0000
Message-ID: <522385.c4615304753@nixpkgs.nixlore.dev>
In-Reply-To: <522385@nixpkgs.nixlore.dev>
References: <522385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522385#issuecomment-4615304753
X-GitHub-Login: amusingimpala75
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

alternately just make the heredoc into an escaped form by replacing the first EOF with 'EOF', making this only need to be a one line change
