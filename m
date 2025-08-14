From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ankiAddons.ankimon: init at 1.288
Date: Thu, 14 Aug 2025 15:51:24 +0000
Message-ID: <430281.r3121124893@nixpkgs.nixlore.dev>
In-Reply-To: <430281@nixpkgs.nixlore.dev>
References: <430281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430281#pullrequestreview-3121124893
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

You don't have a correct sourceRoot, so nothing is getting loaded by Anki. When it does load, you'll probably run into the problems I explained at  https://github.com/NixOS/nixpkgs/pull/404045#discussion_r2113110788 when Fedi tried to do this.
