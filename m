From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jetbrains.jdk: 21.0.9-1163.86 -> 25.0.2-b329.72
Date: Mon, 23 Feb 2026 09:39:36 +0000
Message-ID: <485812.c3943654816@nixpkgs.nixlore.dev>
In-Reply-To: <485812@nixpkgs.nixlore.dev>
References: <485812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485812#issuecomment-3943654816
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Any idea why the new versions are broken on `darwin`? It was working prior to the unified package migration.
@alex-nt 

Prior to the unification `idea-community` pointed to the binary release of IDEA Community on Darwin. Since this no longer exists, `idea-oss` now also points to the source build on Darwin. `jetbrains.jdk` has never worked on Darwin, so the source builds have also never worked. Somebody would need to look into making `jetbrains.jdk` build. I think  @Eveeifyeve wanted to look into it.
