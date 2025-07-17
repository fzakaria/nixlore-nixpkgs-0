From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mods: 1.7.0 -> 1.8.1
Date: Thu, 17 Jul 2025 08:48:43 +0000
Message-ID: <425603.c3083204424@nixpkgs.nixlore.dev>
In-Reply-To: <425603@nixpkgs.nixlore.dev>
References: <425603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425603#issuecomment-3083204424
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By applying the patch to the netdb sources as described above, I can avoid skipping any tests. I believe this approach is preferable. The alternative, as you mentioned, would be to skip the tests and the installation of manpages and shell completions on Darwin.
