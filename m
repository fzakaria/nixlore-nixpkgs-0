From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] graylog-6.3: init at 6.3.10
Date: Thu, 19 Mar 2026 15:57:38 +0000
Message-ID: <499866.c4091232993@nixpkgs.nixlore.dev>
In-Reply-To: <499866@nixpkgs.nixlore.dev>
References: <499866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499866#issuecomment-4091232993
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This is mostly for 25.11. I tried to maintain compatibility with the previous implementation.
> 
> I'd prefer only adding Graylog 6.3 in this PR (which can then be backported) and opening a separate PR to remove EOL Graylog 6.0 and 6.1, which, IMO, should not be backported / removed from stable.

I agree with this, best to mark it vulnerable.
