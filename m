From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newflasher: init at 59
Date: Sun, 05 Apr 2026 14:54:41 +0000
Message-ID: <499564.r4059546193@nixpkgs.nixlore.dev>
In-Reply-To: <499564@nixpkgs.nixlore.dev>
References: <499564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499564#pullrequestreview-4059546193
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. Are the `makeFlags` required? It builds and seems to run fine without them. You could also replace `sha256` with `hash` as it is more modern but this is optional.

Reviewed-by: Hythera <Hythera@users.noreply.github.com>
