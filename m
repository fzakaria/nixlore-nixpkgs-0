From: "asmundo" <asmundo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnet: October 2026 SDK channel updates (8.0, 9.0, 10.0, 11.0)
Date: Tue, 20 Oct 2026 07:22:51 +0000
Message-ID: <574338.c6285654411@nixpkgs.nixlore.dev>
In-Reply-To: <574338@nixpkgs.nixlore.dev>
References: <574338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574338#issuecomment-6285654411
X-GitHub-Login: asmundo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good catch — the dotnet 8 fetch-deps step hit a transient 401 from the Azure DevOps internal feed on my end too, and I'd only verified that the derivation built, not that its write-back step actually ran. Applied your diff for `8.0/deps.json` and folded it into the 8.0 commit. Pushed.
