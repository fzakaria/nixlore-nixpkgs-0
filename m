From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tzpfms: init
Date: Sun, 10 May 2026 05:02:06 +0000
Message-ID: <517991.c4414480605@nixpkgs.nixlore.dev>
In-Reply-To: <517991@nixpkgs.nixlore.dev>
References: <517991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517991#issuecomment-4414480605
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean I know how to maintain patches to Nixpkgs to keep myself booting for now.

I could see this being done as plain systemd

1. must be manually mounting (I do)
2. tzpfms service runs post-import
3. tzpfms service required for mounts matching the affected datasets

It’s just that the services are stringly-typed which isn’t ideal. I was hoping not to have to bite off so much & could copy Clevis.
