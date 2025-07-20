From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nsncd: Skip some tests on big-endian
Date: Sun, 20 Jul 2025 08:14:34 +0000
Message-ID: <426747.c3094261510@nixpkgs.nixlore.dev>
In-Reply-To: <426747@nixpkgs.nixlore.dev>
References: <426747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426747#issuecomment-3094261510
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't quite understand, this needs a bit more digging.

Is the wire protocol different depending on the endianness of the system, or is the serialization endianess-specific, even though it shouldn't?
