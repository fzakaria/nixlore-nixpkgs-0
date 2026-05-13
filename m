From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-lovelace-modules.xiaomi-vacuum-map-card: init at 2.3.2
Date: Wed, 13 May 2026 11:45:57 +0000
Message-ID: <519640.c4440600639@nixpkgs.nixlore.dev>
In-Reply-To: <519640@nixpkgs.nixlore.dev>
References: <519640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519640#issuecomment-4440600639
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One quirk: rollup-plugin-typescript2 0.30 brings an old tslib whose exports uses the legacy "./": "./" subpath. Newer Node won't honour that, so the build can't read tslib/package.json and dies. preBuild rewrites it to "./*": "./*".

Something worth fixing upstream?

> lovelace-xiaomi-vacuum-map-card: init at 2.3.2

home-assistant-custom-lovelace-modules.xiaomi-vacuum-map-card: init at 2.3.2

even if it is very long :melting_face:
