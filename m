From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] immich: 2.2.3 -> 2.3.1
Date: Sat, 22 Nov 2025 16:35:30 +0000
Message-ID: <463349.c3566866481@nixpkgs.nixlore.dev>
In-Reply-To: <463349@nixpkgs.nixlore.dev>
References: <463349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463349#issuecomment-3566866481
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If you are setting your config declaratively, you should set `services.immich.settings.newVersionCheck.enabled = false;`

That's actually the default if you use a declarative config, i.e., if `services.immich.setting` isn't `null`.
