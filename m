From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jimtcl: fix pkg-config detection when cross-compiling
Date: Mon, 30 Nov 2026 20:47:51 +0000
Message-ID: <572641.c7291483024@nixpkgs.nixlore.dev>
In-Reply-To: <572641@nixpkgs.nixlore.dev>
References: <572641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572641#issuecomment-7291483024
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does the feedback from upstream mean, if we would run autoreconfHook, the change would be gone? It don't think that is great, as it could break when someone fixes something unrelated. Do you have an idea how to fix that better?
