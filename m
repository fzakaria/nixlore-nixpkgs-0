From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gz-tools: init at 2.0.4
Date: Sun, 06 Dec 2026 09:45:58 +0000
Message-ID: <432725.c7455355490@nixpkgs.nixlore.dev>
In-Reply-To: <432725@nixpkgs.nixlore.dev>
References: <432725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432725#issuecomment-7455355490
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main issue with the requirements currently in place (or previously requested) is that `gz-tools` builds correctly and passes its tests even without them. Consequently, it is somewhat confusing to mandate features upon which the application is demonstrably not dependent. For the time being, I have addressed this by ensuring that these requirements are verified through additional tests—otherwise, the whole thing simply doesn't make any sense.
