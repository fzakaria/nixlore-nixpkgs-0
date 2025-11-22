From: "parisseb" <parisseb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] giac: 1.9.0-993 -> 2.0.0-19
Date: Sat, 22 Nov 2025 12:55:19 +0000
Message-ID: <463804.c3566688646@nixpkgs.nixlore.dev>
In-Reply-To: <463804@nixpkgs.nixlore.dev>
References: <463804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463804#issuecomment-3566688646
X-GitHub-Login: parisseb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Very strange because line 8474 does only basic pointer arithmetic
 longlong * ptr= &buffer[C],*ptrend=&buffer[0]+cmax-4;
it does not access to the pointed area.
Does icas still crash if you replace &buffer[C] by &buffer[0]+C?
