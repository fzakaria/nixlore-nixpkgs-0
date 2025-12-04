From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskell.{compiler,packages}.microhs: init at 0.15.4.0
Date: Thu, 04 Dec 2025 21:29:19 +0000
Message-ID: <460845.r3542116253@nixpkgs.nixlore.dev>
In-Reply-To: <460845@nixpkgs.nixlore.dev>
References: <460845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460845#pullrequestreview-3542116253
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If there is no specific need for other versions, I see no reason to keep them.

I propose we strive for the least amount of mhs compilers possible to complete bootstrap to the newest one.  
Ideally, this would be 1 but that's unrealistic. 

I could see a chain like this though:

0. hugs-compatible mhs ran/built via hugs
1. mhs that can build latest
2. latest mhs
