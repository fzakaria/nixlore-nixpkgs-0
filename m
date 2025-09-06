From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] odhcp6c: init at 0-unstable-2025-02-06
Date: Sat, 06 Sep 2025 19:54:31 +0000
Message-ID: <440702.c3263169775@nixpkgs.nixlore.dev>
In-Reply-To: <440702@nixpkgs.nixlore.dev>
References: <440702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440702#issuecomment-3263169775
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it's not supposed to get built on Darwin, you should probable adjust `meta.platforms` accordingly.
