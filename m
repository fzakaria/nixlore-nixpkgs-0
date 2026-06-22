From: "fengmk2" <fengmk2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vite-plus: init at 1.1.0
Date: Mon, 22 Jun 2026 02:28:46 +0000
Message-ID: <533925.rc3449504880@nixpkgs.nixlore.dev>
In-Reply-To: <533925.rc3449449232@nixpkgs.nixlore.dev>
References: <533925@nixpkgs.nixlore.dev> <533925.rc3449449232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533925#discussion_r3449504880
X-GitHub-Login: fengmk2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vite-plus/npm/package-lock.json b/pkgs/by-name/vi/vite-plus/npm/package-lock.json

Directly using [pnpm-lock.yaml](https://github.com/voidzero-dev/vite-plus/blob/main/pnpm-lock.yaml) is currently not feasible, as it is the lock file of the vite-plus monorepo rather than the lock file of [packages/cli](https://github.com/voidzero-dev/vite-plus/blob/main/packages/cli) after publication.
