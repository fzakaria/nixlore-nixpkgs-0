From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flyctl: 0.3.172 -> 0.3.209
Date: Mon, 10 Nov 2025 16:10:34 +0000
Message-ID: <453033.c3512621765@nixpkgs.nixlore.dev>
In-Reply-To: <453033@nixpkgs.nixlore.dev>
References: <453033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453033#issuecomment-3512621765
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please split the commit so that there is one commit adding you to the maintainers file, one adding you as a maintainer to flyctl, and one actually updating the flyctl version.

Otherwise it makes it difficult to cherry pick or rollback the version updates without also dropping you as a maintainer globally - this could create problems for any other packages you maintain in the future.
