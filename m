From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_Request:_supabase_2.17.0_=E2=86=92_2.27.2?=
Date: Wed, 14 Jan 2026 19:29:55 +0000
Message-ID: <480059.c3751248562@nixpkgs.nixlore.dev>
In-Reply-To: <480059@nixpkgs.nixlore.dev>
References: <480059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480059#issuecomment-3751248562
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd like to drop the package (gotrue*), but it's still a requirement for supabase

It looks like they just renamed [gotrue](https://pypi.org/project/gotrue/) to [supabase-auth](https://pypi.org/project/supabase-auth/), which is still a dependency of supabase, and continued development under that name. Same for [supafunc](https://pypi.org/project/supafunc/) → [supabase-functions](https://pypi.org/project/supabase-functions/).
