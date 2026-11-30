From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: use uppercase size unit suffix
Date: Mon, 30 Nov 2026 20:05:30 +0000
Message-ID: <576833.c7290393282@nixpkgs.nixlore.dev>
In-Reply-To: <576833@nixpkgs.nixlore.dev>
References: <576833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576833#issuecomment-7290393282
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Using uppercase can discriminate `m` for mebibytes in size or minute in time. Some time interval units remains lowercase such as `services.nginx.proxyCachePath.<name>.inactive`:

M can also be months. I don't think this change improves anything other than creating potential merge conflicts.
