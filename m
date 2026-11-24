From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration-ng: use EnqueueUnitJobMany() for units
Date: Tue, 24 Nov 2026 23:20:41 +0000
Message-ID: <586729.c7147293679@nixpkgs.nixlore.dev>
In-Reply-To: <586729@nixpkgs.nixlore.dev>
References: <586729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586729#issuecomment-7147293679
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for taking another look, much appreciated!

I'm __not__ fully done with your review yet, I have to look into the fallback behavior again. I'm not 100% sure if we should fall back in more cases, but I'd have to check which errors to expect from the Enqueue* RPC (and be a bit more awake to think this through).
