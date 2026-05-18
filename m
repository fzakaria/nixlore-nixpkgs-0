From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-next] nixos/system: fix build with structuredAttrs
Date: Mon, 18 May 2026 19:27:49 +0000
Message-ID: <521677.c4481230158@nixpkgs.nixlore.dev>
In-Reply-To: <521677@nixpkgs.nixlore.dev>
References: <521677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521677#issuecomment-4481230158
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this is where `__structuredAttrs` was enabled: https://github.com/NixOS/nixpkgs/pull/498925
