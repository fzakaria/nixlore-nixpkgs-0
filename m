From: "JollyDevelopment" <JollyDevelopment@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.05] interstellar: init at 0.9.3
Date: Tue, 02 Sep 2025 13:28:48 +0000
Message-ID: <439524.c3245356283@nixpkgs.nixlore.dev>
In-Reply-To: <439524@nixpkgs.nixlore.dev>
References: <439524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439524#issuecomment-3245356283
X-GitHub-Login: JollyDevelopment
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The backport PR build failed because the Flutter-related fixes were not backported.

ah yeah, I see dart is still at 3.7 in 25.05. I'll just close this and keep an eye on dart, then make a manual back-port if/when. Ty.
