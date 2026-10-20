From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot-mono: allow using dotnet from environment
Date: Tue, 20 Oct 2026 10:14:16 +0000
Message-ID: <563053.c6288622976@nixpkgs.nixlore.dev>
In-Reply-To: <563053@nixpkgs.nixlore.dev>
References: <563053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563053#issuecomment-6288622976
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

took the changes from https://github.com/NixOS/nixpkgs/pull/539798 and made them conditional on `useDotnetFromEnv`, also rebased on master to fix that build issue

both godot-mono and rhythia build and everything seems to be working fine
