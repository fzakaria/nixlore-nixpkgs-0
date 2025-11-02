From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gradle: pass through wrapper override arguments to unwrapped Gradle
Date: Sun, 02 Nov 2025 22:58:33 +0000
Message-ID: <457911.c3478456641@nixpkgs.nixlore.dev>
In-Reply-To: <457911@nixpkgs.nixlore.dev>
References: <457911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457911#issuecomment-3478456641
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, so your usecase was truly in line with just exposing the gen function again. We can do that by just exposing it in gradle-packages instead of toplevel.
