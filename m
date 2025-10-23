From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: disable enableDefaultPie when !hasSharedLibraries
Date: Thu, 23 Oct 2025 00:35:05 +0000
Message-ID: <452791.c3434666653@nixpkgs.nixlore.dev>
In-Reply-To: <452791@nixpkgs.nixlore.dev>
References: <452791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452791#issuecomment-3434666653
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My guess is that it doesn’t break on platforms that *support* shared libraries even when we’re not using them, but it does break on platforms that don’t support them at all? (But I am just guessing and have done no investigation.)
