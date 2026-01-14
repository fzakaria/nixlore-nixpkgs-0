From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: cleanup fetchFromGitLab default value
Date: Wed, 14 Jan 2026 10:36:15 +0000
Message-ID: <478670.c3748883295@nixpkgs.nixlore.dev>
In-Reply-To: <478670@nixpkgs.nixlore.dev>
References: <478670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478670#issuecomment-3748883295
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we at least have ```domain = "gitlab.freedesktop.org";``` and giving a helpful error message is nice when people use defaut value, it also reduces number of lines per package slightly. We don't have same problem for fetchFromGithub
