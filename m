From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccls: hardcode script directory
Date: Thu, 19 Feb 2026 13:22:22 +0000
Message-ID: <492035.c3927287265@nixpkgs.nixlore.dev>
In-Reply-To: <492035@nixpkgs.nixlore.dev>
References: <492035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492035#issuecomment-3927287265
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you have a symlink to the ccls binary, and try to run it through it, it'll fail to find the .ccls-wrapped binary
