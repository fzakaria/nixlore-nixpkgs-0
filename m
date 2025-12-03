From: "masrlinu" <masrlinu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acli: init at 1.3.7
Date: Wed, 03 Dec 2025 12:40:39 +0000
Message-ID: <446714.c3606674025@nixpkgs.nixlore.dev>
In-Reply-To: <446714@nixpkgs.nixlore.dev>
References: <446714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446714#issuecomment-3606674025
X-GitHub-Login: masrlinu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems like this commit breaks compatibility with macOS

So did acli and it's plugins work on Mac without buildFHSEnv? If yes, we can create a specific Mac version without buildFHSEnv. If not, do you have an idea, how to get it working on Mac?
