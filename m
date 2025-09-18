From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] prisma-language-server: init at 6.16.2
Date: Thu, 18 Sep 2025 19:46:14 +0000
Message-ID: <444038.rc2360935937@nixpkgs.nixlore.dev>
In-Reply-To: <444038@nixpkgs.nixlore.dev>
References: <444038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444038#discussion_r2360935937
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prisma-language-server/package-lock.json b/pkgs/by-name/pr/prisma-language-server/package-lock.json

Is there a specific reason that we vendor our own `package-lock.json` here? The repo contains [one](https://github.com/prisma/language-tools/blob/main/packages/language-server/package-lock.json), so AFAIK we should be able to use the upstream lock.

On my test build it seemed to have build fine (tho i did not test the output binary)
