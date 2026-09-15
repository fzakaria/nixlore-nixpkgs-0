From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] godot-mono: allow using dotnet from environment
Date: Tue, 15 Sep 2026 13:43:57 +0000
Message-ID: <563053.c5681210550@nixpkgs.nixlore.dev>
In-Reply-To: <563053@nixpkgs.nixlore.dev>
References: <563053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563053#issuecomment-5681210550
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See also https://github.com/NixOS/nixpkgs/pull/539798, which is basically what I suggested, but unconditional.  That one is stuck because it's a breaking change, but if we put it behind a flag it should be fine.
