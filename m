From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kopia-ui: fix desktop icon not showing
Date: Mon, 29 Sep 2025 17:29:23 +0000
Message-ID: <447225.c3348172231@nixpkgs.nixlore.dev>
In-Reply-To: <447225@nixpkgs.nixlore.dev>
References: <447225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447225#issuecomment-3348172231
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like it inherits the behavior from QT, which will see `kopia` as a more generic version of `kopia-ui` (it splits by dashes): https://specifications.freedesktop.org/icon-naming-spec/latest/#guidelines
