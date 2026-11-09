From: "artogahr" <artogahr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] apify-cli: init at 1.12.0; mcpc: init at 0.8.0
Date: Mon, 09 Nov 2026 21:20:22 +0000
Message-ID: <581763.c6751761201@nixpkgs.nixlore.dev>
In-Reply-To: <581763@nixpkgs.nixlore.dev>
References: <581763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581763#issuecomment-6751761201
X-GitHub-Login: artogahr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thank you @SuperSandro2000 , I pushed two new commits with your changes folded in to keep the commits clean

edit: also changed
```--replace-fail ' = DEVELOPMENT_HASH_MARKER;' ' = "v${finalAttrs.version}";'```
to
```--replace-fail ' = DEVELOPMENT_HASH_MARKER;' ' = "${finalAttrs.src.tag}";'```
in the same vein
