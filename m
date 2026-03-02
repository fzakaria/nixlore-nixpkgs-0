From: "paulmiro" <paulmiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyseerr: rename jellyseerr to seerr
Date: Mon, 02 Mar 2026 10:07:59 +0000
Message-ID: <450093.c3983390008@nixpkgs.nixlore.dev>
In-Reply-To: <450093@nixpkgs.nixlore.dev>
References: <450093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450093#issuecomment-3983390008
X-GitHub-Login: paulmiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Porting the config from `services.jellyseerr` to `services.seerr` (e.g. with mkRenamedOptionModule) would cause the same problems as highlighted in #372423, because the data in the existing state directory would be ignored.
On publicly accessible instances, this would allow anyone on the internet to create the initial admin account.
