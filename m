From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [Backport staging-25.05] versionCheckHook: Default `versionCheckProgram` to `mainProgram`
Date: Tue, 21 Oct 2025 15:19:42 +0000
Message-ID: <454228.r3361359021@nixpkgs.nixlore.dev>
In-Reply-To: <454228@nixpkgs.nixlore.dev>
References: <454228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454228#pullrequestreview-3361359021
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I don’t think it’s acceptable to make `meta` cause rebuilds on the release branch. This change has been controversial enough in unstable; see e.g. https://github.com/NixOS/nixpkgs/pull/412768#issuecomment-3148779355 and https://github.com/NixOS/nixpkgs/pull/430810.
