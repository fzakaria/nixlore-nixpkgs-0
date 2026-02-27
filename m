From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] various: move qt6 applications to by-name (easy cases)
Date: Fri, 27 Feb 2026 18:04:04 +0000
Message-ID: <476463.c3974301429@nixpkgs.nixlore.dev>
In-Reply-To: <476463@nixpkgs.nixlore.dev>
References: <476463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476463#issuecomment-3974301429
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Beware that jumping straight to warnAlias blocks trivial backporting to the stable branch. Please use non-warning aliases first, then add the warning later/in a separate PR. Related: https://github.com/nixos/nixpkgs/issues/493853
