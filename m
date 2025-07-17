From: "langsjo" <langsjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cxxmatrix: init at 0-unstable-2024-06-17
Date: Thu, 17 Jul 2025 09:57:07 +0000
Message-ID: <425836.c3083423166@nixpkgs.nixlore.dev>
In-Reply-To: <425836@nixpkgs.nixlore.dev>
References: <425836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425836#issuecomment-3083423166
X-GitHub-Login: langsjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You'll also have to reorder the commits. The first commit refers to the maintainer entry that is only introduced in the second commit, which makes evaluation fail on that commit. So just swap the order of the commits :+1:
