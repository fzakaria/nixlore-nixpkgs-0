From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: Add package version tests to integration tests
Date: Fri, 19 Sep 2025 00:18:36 +0000
Message-ID: <443216.c3310071278@nixpkgs.nixlore.dev>
In-Reply-To: <443216@nixpkgs.nixlore.dev>
References: <443216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443216#issuecomment-3310071278
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait I don't understand; why do we want this? It's not like there's any risk of a different version leaking in somehow, and this just makes it more annoying to bisect systemd bugs.
