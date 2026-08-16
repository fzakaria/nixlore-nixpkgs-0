From: "Viruzaum" <Viruzaum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: use buildFHSEnv to fix krisp
Date: Sun, 16 Aug 2026 18:46:29 +0000
Message-ID: <544831.c5309080253@nixpkgs.nixlore.dev>
In-Reply-To: <544831@nixpkgs.nixlore.dev>
References: <544831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544831#issuecomment-5309080253
X-GitHub-Login: Viruzaum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems to have broken screen share for me and a few others, it only works with `useFHSEnv = false;`. Without it the stream starts and immediately ends.
