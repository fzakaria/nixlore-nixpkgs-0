From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: signal-desktop: memory leak
Date: Sun, 05 Apr 2026 21:02:24 +0000
Message-ID: <507068.c4189523820@nixpkgs.nixlore.dev>
In-Reply-To: <507068@nixpkgs.nixlore.dev>
References: <507068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/507068#issuecomment-4189523820
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can more or less confirm this. I had similar issues with Signal causing huge lag spikes and then being terminated in the past. Although it did occur very rarely. This is probably an upstream issue and not due to our packaging though I didn't look very deep into the issue.
