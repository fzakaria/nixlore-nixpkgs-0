From: "nyabinary" <nyabinary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Contracts RFC 189
Date: Mon, 25 Aug 2025 13:48:20 +0000
Message-ID: <432529.c3220361287@nixpkgs.nixlore.dev>
In-Reply-To: <432529@nixpkgs.nixlore.dev>
References: <432529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432529#issuecomment-3220361287
X-GitHub-Login: nyabinary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Let me just second @roberth that this should absolutely leverage Modular Services (#428084). Modular services removes us from "singleton" hell making the interface / instance distinction much clearer.
> 
> (In contrast, if you only have a single "PostgreSQL", for example, it is much harder to learn the difference between "the PostgresSQL module interface" (contract) an "_a_ PostgresSQL instance", because all there is the "_the_ PostgresSQL instance".)

How would this work even, wouldn't this change a lot of the RFC as its implemented right now?
