From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mattermost: add .patch files for user limit and banner removal
Date: Mon, 25 May 2026 02:46:22 +0000
Message-ID: <522925.c4531118113@nixpkgs.nixlore.dev>
In-Reply-To: <522925@nixpkgs.nixlore.dev>
References: <522925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522925#issuecomment-4531118113
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One alternative I'll put forward if the licensing thing doesn't pan out is disabling these by default with a package option and being able to enable them with a module option so it doesn't get cached on Hydra and people have the ability to choose. You can already override which Mattermost your module uses, FWIW.

If we do it that way, the backport to 26.05 also won't be breaking due to the "new but not really" license terms if we just add to the existing Mattermost changelog.
