From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] future-cursors: init
Date: Tue, 21 Jul 2026 15:14:57 +0000
Message-ID: <519926.c5035770773@nixpkgs.nixlore.dev>
In-Reply-To: <519926@nixpkgs.nixlore.dev>
References: <519926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519926#issuecomment-5035770773
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please check the CI results to see what needs to be fixed.

- commits need to be squashed
- `nixfmt` must be run on the package file
- `__structuredAttrs = true;` and `strictDeps = true;` need to be added to the package
