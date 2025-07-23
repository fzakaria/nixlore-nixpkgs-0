From: "M0streng0" <M0streng0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kavita: 0.8.5.11 -> 0.8.7
Date: Wed, 23 Jul 2025 19:49:22 +0000
Message-ID: <427104.c3109927087@nixpkgs.nixlore.dev>
In-Reply-To: <427104@nixpkgs.nixlore.dev>
References: <427104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427104#issuecomment-3109927087
X-GitHub-Login: M0streng0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As suggested by @nevivurn, I removed the restore-migrations patch since it's not needed for the 24.11 -> 25.05 upgrade path. I agree with this approach and added a comment explaining upstream's migration behavior for future reference.
