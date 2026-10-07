From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: do not allow lossy silent downgrades
Date: Wed, 07 Oct 2026 09:12:30 +0000
Message-ID: <550497.c6034791691@nixpkgs.nixlore.dev>
In-Reply-To: <550497@nixpkgs.nixlore.dev>
References: <550497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550497#issuecomment-6034791691
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It shows a warning message with a button to wipe state if desired IIRC. This is the only sensible thing to do IMHO and the upstream-intended behaviour. 

We're currently explicitly overriding that to always attempt to open the profile anyway and automatically wipe incompatible state if necessary, without warning.
