From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages: Migrate to rocm-systems/rocm-libraries monorepos
Date: Mon, 16 Mar 2026 14:26:15 +0000
Message-ID: <500021.c4068056117@nixpkgs.nixlore.dev>
In-Reply-To: <500021@nixpkgs.nixlore.dev>
References: <500021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500021#issuecomment-4068056117
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LunNova please see again. I decided to make rocm-libraries monorepo unification under the same PR because I designed the abstraction to cover both monorepos at once. The single update via rocm-core drives all monorepos relevant packages.
