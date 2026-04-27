From: "Anseryde" <Anseryde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Krita: Python plugins not showing up under Tools> Scripts
Date: Mon, 27 Apr 2026 10:27:37 +0000
Message-ID: <513752.c4326191965@nixpkgs.nixlore.dev>
In-Reply-To: <513752@nixpkgs.nixlore.dev>
References: <513752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513752#issuecomment-4326191965
X-GitHub-Login: Anseryde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, apparently it was my use of uv and its installed python version somehow interfering with krita's python PATH.

I told uv to remove its own python versions and use the system version instead, and the issue is no longer present.
