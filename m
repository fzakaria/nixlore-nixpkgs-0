From: "ire4ever1190" <ire4ever1190@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nim: huge refactor of packages
Date: Wed, 01 Apr 2026 12:28:10 +0000
Message-ID: <496960.c4169749185@nixpkgs.nixlore.dev>
In-Reply-To: <496960@nixpkgs.nixlore.dev>
References: <496960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496960#issuecomment-4169749185
X-GitHub-Login: ire4ever1190
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ire4ever1190 Are you sure your importc patch works on darwin?

Sorry I don't have a Mac so I wasn't able to test for darwin. Don't believe it's related though? My patch was just to let it compile when building statically (nim was throwing issues when compiling)

Could the patch file be out of sync maybe? Though looking upstream nothing stands out
