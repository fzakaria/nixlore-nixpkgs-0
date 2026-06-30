From: "CertainLach" <CertainLach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.vectorchord: fix build with rustc 1.96
Date: Tue, 30 Jun 2026 16:55:37 +0000
Message-ID: <537113.c4845954627@nixpkgs.nixlore.dev>
In-Reply-To: <537113@nixpkgs.nixlore.dev>
References: <537113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537113#issuecomment-4845954627
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patch I submitted to VectorChord fixes the individual crate build, but then fat lto during the full extension build breaks it back
Disabling hardening works fine here, so I believe some of them are causing a miscompilation
