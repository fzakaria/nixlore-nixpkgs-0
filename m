From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm_10_29_2: mark insecure
Date: Sun, 28 Jun 2026 20:54:35 +0000
Message-ID: <535889.c4827364936@nixpkgs.nixlore.dev>
In-Reply-To: <535889@nixpkgs.nixlore.dev>
References: <535889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535889#issuecomment-4827364936
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think that build time dependency CVEs should be taken this seriously to break many packages, are end users actually affected?

Is there a way to determine which package is a build time dependency, and which isn't for this type of builder? I know that the Python builder can technically do that (at least it has a specific attribute for that), not sure if this is applicable to all builders.
