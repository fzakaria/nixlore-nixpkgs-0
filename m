From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/traefik: refactor
Date: Thu, 22 Jan 2026 04:19:07 +0000
Message-ID: <482512.c3782428758@nixpkgs.nixlore.dev>
In-Reply-To: <482512@nixpkgs.nixlore.dev>
References: <482512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482512#issuecomment-3782428758
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reorganised the module, and dropped `dynamic.settings` and `extraFiles`, so we just have `dynamic.files` instead.
