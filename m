From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gcc enable-default-pie change breaks at least one exotic cross system
Date: Wed, 15 Oct 2025 16:30:28 +0000
Message-ID: <450146.c3407331607@nixpkgs.nixlore.dev>
In-Reply-To: <450146@nixpkgs.nixlore.dev>
References: <450146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/450146#issuecomment-3407331607
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`newlib` again. I wonder if we should condition this on `targetPlatform.libc`
