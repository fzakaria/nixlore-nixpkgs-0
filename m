From: "DemiMarie" <DemiMarie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_NixOS:_`scudo`_malloc_provider_causes_=E2=80=9Cmemory_exhau?= =?utf-8?q?sted=E2=80=9D_in_`dd`_and_`cat_-v`?=
Date: Mon, 10 Nov 2025 18:12:43 +0000
Message-ID: <459884.c3513252168@nixpkgs.nixlore.dev>
In-Reply-To: <459884@nixpkgs.nixlore.dev>
References: <459884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459884#issuecomment-3513252168
X-GitHub-Login: DemiMarie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Scudo seems to be used in Android and Fuchsia, neither of which use glibc.  Therefore, I suspect its use with glibc is badly tested.
