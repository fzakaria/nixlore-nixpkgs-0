From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] z3: version macos compat patches
Date: Fri, 06 Feb 2026 00:00:16 +0000
Message-ID: <487470.c3857053717@nixpkgs.nixlore.dev>
In-Reply-To: <487470@nixpkgs.nixlore.dev>
References: <487470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487470#issuecomment-3857053717
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Technically, vampire on 25.11 should also use old z3 (they pin it to ensure compatibilty as much as possible), but the old build process didn't do that. I changed it with the major version change to 5.0.0, including completely changing the build system, and haven't backported the changes because it seemed like a little much for a backport
