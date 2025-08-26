From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: require GitHub handle (enforce via CI)
Date: Tue, 26 Aug 2025 15:08:14 +0000
Message-ID: <437085.c3224580303@nixpkgs.nixlore.dev>
In-Reply-To: <437085@nixpkgs.nixlore.dev>
References: <437085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437085#issuecomment-3224580303
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> consider the githubId the source of truth

If the CI happens to use the GitHub name as the ping mechanism, in practice, that's the source of truth; and if the CI doesn't use the GitHub name, what was it there for?

(I believe that CI/etc uses the GitHub name, but I haven't checked the places where pings occur.)
