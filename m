From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gaypanel: init at 1.0.0
Date: Sun, 01 Nov 2026 17:04:12 +0000
Message-ID: <544536.c6561088241@nixpkgs.nixlore.dev>
In-Reply-To: <544536@nixpkgs.nixlore.dev>
References: <544536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544536#issuecomment-6561088241
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

    (gaypanel:1059531): GLib-GIO-CRITICAL **: 17:57:52.245: g_settings_schema_source_lookup: assertion 'source != NULL' failed

it might need `wrapGAppsHook4` in `nativeBuildInputs`
