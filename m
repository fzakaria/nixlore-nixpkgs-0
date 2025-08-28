From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.tmon: don't inherit makeFlags from kernel
Date: Thu, 28 Aug 2025 07:07:09 +0000
Message-ID: <437349.c3232216802@nixpkgs.nixlore.dev>
In-Reply-To: <437349@nixpkgs.nixlore.dev>
References: <437349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437349#issuecomment-3232216802
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! If you're interested in a follow-up, we probably don't need to be building one version per kernel at all — we could move this to by-name, and get the source from linuxHeaders, to have a single up-to-date version, like we do for bpftools.
