From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.blueprints-updater: use httpx optional-dependency to get h2
Date: Thu, 11 Jun 2026 13:53:33 +0000
Message-ID: <529992.c4681301808@nixpkgs.nixlore.dev>
In-Reply-To: <529992@nixpkgs.nixlore.dev>
References: <529992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529992#issuecomment-4681301808
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fair enough.

In practice homeassistant requires httpx[http2] ~= h2 during its tests, too. And fails to declare it, so it gets into there randomly.
