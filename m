From: "Conni2461" <Conni2461@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dovecot: Fix building with Lua
Date: Thu, 16 Jul 2026 07:03:39 +0000
Message-ID: <539913.c4989114476@nixpkgs.nixlore.dev>
In-Reply-To: <539913@nixpkgs.nixlore.dev>
References: <539913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539913#issuecomment-4989114476
X-GitHub-Login: Conni2461
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so hope that helps. dovecot_2_4 and dovecot_2_3 build without any issues. dovecot_pigeonhole is already broken on unstable: https://hydra.nixos.org/job/nixpkgs/unstable/dovecot_pigeonhole.aarch64-darwin and https://hydra.nixos.org/job/nixpkgs/unstable/dovecot_pigeonhole_2_4.aarch64-darwin 

I cant reproduce the regression in this PR
