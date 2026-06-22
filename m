From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpmConfigHook: allow opt-out
Date: Mon, 22 Jun 2026 15:36:35 +0000
Message-ID: <534242.c4770076173@nixpkgs.nixlore.dev>
In-Reply-To: <534242@nixpkgs.nixlore.dev>
References: <534242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534242#issuecomment-4770076173
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The thing that fails is `netbird-ui.goModules` specifically, which is an override of `netbird` that adds the hook.
