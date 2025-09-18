From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frigate: add configureNginx option
Date: Thu, 18 Sep 2025 14:22:32 +0000
Message-ID: <435960.c3307746714@nixpkgs.nixlore.dev>
In-Reply-To: <435960@nixpkgs.nixlore.dev>
References: <435960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435960#issuecomment-3307746714
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You cannot run frigate without nginx. The whole stack integrates with nginx for auth and media streaming.

You can move nginx to another port however.
