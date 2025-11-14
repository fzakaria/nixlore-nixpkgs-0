From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ytui-music: 2.0.0-rc1 -> 2.0.0-rc1-unstable-2025-03-03 after unbreak
Date: Fri, 14 Nov 2025 11:04:30 +0000
Message-ID: <461301.c3532215868@nixpkgs.nixlore.dev>
In-Reply-To: <461301@nixpkgs.nixlore.dev>
References: <461301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461301#issuecomment-3532215868
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally i would prefer `2.0.0-rc1-unstable-...`, because `2.0.0-rc1` -> `0-unstable-...` would suggest a downgrade (which is not the case here).
Doing `2.0.0-unstable-...` is wrong, because that breaks once `2.0.0` is actually released.
