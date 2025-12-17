From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clang-tools: fix C++ include paths not being passed to tools
Date: Wed, 17 Dec 2025 22:53:19 +0000
Message-ID: <468130.c3667507283@nixpkgs.nixlore.dev>
In-Reply-To: <468130@nixpkgs.nixlore.dev>
References: <468130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468130#issuecomment-3667507283
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, i didnt' know the existence of #462747 . but that approach looks wrong. now cxx include paths are added to `CPATH` too, which might cause conflicts
