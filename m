From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rocq-core_9_3: init at 9.3+rc1
Date: Thu, 30 Jul 2026 17:32:44 +0000
Message-ID: <544800.c5134185650@nixpkgs.nixlore.dev>
In-Reply-To: <544800@nixpkgs.nixlore.dev>
References: <544800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544800#issuecomment-5134185650
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change seems to have introduced `aac-tactics-8.15.0` use (without hash) while previously it used `aac-tactics-8.15.1` (yes?). Added missing hash as a possible fix:
- https://github.com/NixOS/nixpkgs/pull/547466
