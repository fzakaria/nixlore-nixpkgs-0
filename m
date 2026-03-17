From: "Awakened-Redstone" <Awakened-Redstone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ant: fix wrapper to not pass blank library path
Date: Tue, 17 Mar 2026 16:18:01 +0000
Message-ID: <500759.c4076226549@nixpkgs.nixlore.dev>
In-Reply-To: <500759@nixpkgs.nixlore.dev>
References: <500759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500759#issuecomment-4076226549
X-GitHub-Login: Awakened-Redstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anyone curious on why that is different on Java 25, it may be due to [JDK-8324539](https://bugs.openjdk.org/browse/JDK-8324539)
I spent a good while trying to understand it, and this is the best I got on my finds.
